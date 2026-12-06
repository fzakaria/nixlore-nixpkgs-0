From: "eveeifyeve" <open-source@eveeifyeve.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coreeq: init at 1.10
Date: Sun, 06 Dec 2026 05:59:12 +0000
Message-ID: <598214.patch.46f8d7802e40@nixpkgs.nixlore.dev>
In-Reply-To: <598214@nixpkgs.nixlore.dev>
References: <598214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598214/commits/46f8d7802e40b51a42b27fd253bf79c9c935a1be
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: glm-5.3-flash
---
 pkgs/by-name/co/coreeq/Package.swift        |  50 ++++++
 pkgs/by-name/co/coreeq/compile-xcstrings.py | 186 ++++++++++++++++++++
 pkgs/by-name/co/coreeq/package.nix          | 119 +++++++++++++
 3 files changed, 355 insertions(+)
 create mode 100644 pkgs/by-name/co/coreeq/Package.swift
 create mode 100755 pkgs/by-name/co/coreeq/compile-xcstrings.py
 create mode 100644 pkgs/by-name/co/coreeq/package.nix

diff --git a/pkgs/by-name/co/coreeq/Package.swift b/pkgs/by-name/co/coreeq/Package.swift
new file mode 100644
index 000000000000..d3f08803dbdd
--- /dev/null
+++ b/pkgs/by-name/co/coreeq/Package.swift
@@ -0,0 +1,50 @@
+// swift-tools-version: 6.0
+//
+// Upstream builds with `xcodebuild` (CoreEQ.xcodeproj) and ships no
+// Package.swift; this manifest reproduces that project's Release settings for
+// SwiftPM (see project.pbxproj). String Catalogs are excluded because the
+// build system would shell out to `xcstringstool`, which ships only with
+// Xcode; package.nix compiles the catalog when installing the bundle instead.
+
+import PackageDescription
+
+let package = Package(
+    name: "CoreEQ",
+    defaultLocalization: "en",
+    platforms: [
+        // Matches MACOSX_DEPLOYMENT_TARGET: the engine calls the process-tap
+        // APIs (AudioHardwareCreateProcessTap, macOS 14.2+) unguarded.
+        .macOS("14.2"),
+    ],
+    targets: [
+        .executableTarget(
+            name: "CoreEQ",
+            path: "CoreEQ",
+            exclude: [
+                "Resources/InfoPlist.xcstrings",
+                "Resources/Localizable.xcstrings",
+            ],
+            resources: [
+                .copy("Resources/AppIcon.icns"),
+                .copy("Resources/AppIcon.icon"),
+                .copy("Resources/AutoEq-LICENSE.txt"),
+                .copy("Resources/MenuBarIconSlashTemplate.png"),
+                .copy("Resources/MenuBarIconSlashTemplate@2x.png"),
+                .copy("Resources/MenuBarIconTemplate.png"),
+                .copy("Resources/MenuBarIconTemplate@2x.png"),
+            ],
+            swiftSettings: [
+                // Xcode's Release builds define COREEQ_TCC_SPI
+                // (SWIFT_ACTIVE_COMPILATION_CONDITIONS), which allows looking
+                // up TCC's private entry points with dlsym at runtime.
+                .define("COREEQ_TCC_SPI"),
+                .enableUpcomingFeature("ExistentialAny"),
+                .enableUpcomingFeature("ImmutableWeakCaptures"),
+                .enableUpcomingFeature("InferIsolatedConformances"),
+                .enableUpcomingFeature("InternalImportsByDefault"),
+                .enableUpcomingFeature("MemberImportVisibility"),
+                .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
+            ]
+        )
+    ]
+)
diff --git a/pkgs/by-name/co/coreeq/compile-xcstrings.py b/pkgs/by-name/co/coreeq/compile-xcstrings.py
new file mode 100755
index 000000000000..901d38f4f164
--- /dev/null
+++ b/pkgs/by-name/co/coreeq/compile-xcstrings.py
@@ -0,0 +1,186 @@
+#!/usr/bin/env python3
+"""Compile an Apple String Catalog (.xcstrings) into .strings and .stringsdict.
+
+Xcode compiles String Catalogs with `xcstringstool`, which ships only with
+Xcode; the SwiftPM build system shells out to it, so a package built without
+Xcode cannot process `.xcstrings` files. This reproduces the part of that
+pipeline that a bundle needs at runtime:
+
+- entries with a plain source-language string go into `<table>.strings`;
+- entries whose source language has plural variations, and entries using
+  substitutions (`%#@name@` in the string), go into `<table>.stringsdict`,
+  keyed by their original string.
+
+The stringsdict shapes are the ones the runtime formats correctly, checked
+against Foundation itself (an entry's plural rule owns its whole sentence,
+including the format spec; a substitution's variable consumes its argument in
+order, so positional prefixes before the first variable reference are dropped,
+and `%arg` becomes the variable's real format spec).
+
+Only the source language is emitted. CoreEQ ships English only, and keys
+without a source-language entry are skipped: the runtime then formats the key
+itself, which is exactly what it would do with the entry present, since for
+the source language the value is the key.
+
+usage: compile-xcstrings.py CATALOG.xcstrings SOURCE_LANGUAGE OUTPUT_DIR
+"""
+
+import json
+import plistlib
+import re
+import sys
+
+# A printf-style format specification, including length modifiers and
+# positional prefixes (`%1$lld`, `%@`, `%d`, ...).
+FORMAT_SPEC = re.compile(r"%(?:[0-9]+\$)?(?:ll|hh|h|l)?[diouxXeEfgGcsSpaA@]")
+# A positional prefix within such a specification (`1$` in `%1$lld`).
+POSITIONAL_PREFIX = re.compile(r"%([0-9]+\$)")
+
+
+def fail(message):
+    print(f"compile-xcstrings: {message}", file=sys.stderr)
+    sys.exit(1)
+
+
+def format_value_type(spec):
+    """The `NSStringFormatValueTypeKey` for a specification: `%1$lld` -> lld."""
+    return spec[1:].lstrip("0123456789$")
+
+
+def string_unit(unit, key):
+    if "variations" in unit or "stringUnit" not in unit:
+        fail(f"{key!r}: unit without a stringUnit")
+    return unit["stringUnit"]["value"]
+
+
+def plural_variable(units, value_type, key):
+    """A stringsdict variable dict for the plural units of one entry."""
+    variable = {
+        "NSStringFormatSpecTypeKey": "NSStringPluralRuleType",
+        "NSStringFormatValueTypeKey": value_type,
+    }
+    for unit in sorted(units):
+        variable[unit] = string_unit(units[unit], key)
+    return variable
+
+
+def entry_output(key, entry, language):
+    """What to emit for one catalog entry: ("skip", None), ("plain", (key,
+    value)) or ("plural", (table-key, stringsdict-entry))."""
+    source = entry.get("localizations", {}).get(language, {})
+    variations = source.get("variations", {})
+    if "device" in variations:
+        fail(f"{key!r}: device variations are not supported")
+
+    # An entry whose whole string is one plural rule: the key carries the
+    # sentence and the single format spec, the variable carries everything.
+    units = variations.get("plural", {})
+    if units:
+        specs = FORMAT_SPEC.findall(key)
+        if len(specs) != 1:
+            fail(f"{key!r}: plural keys with exactly one format spec are supported")
+        return "plural", (
+            key,
+            {
+                "NSStringLocalizedFormatKey": "%#@count@",
+                "count": plural_variable(units, format_value_type(specs[0]), key),
+            },
+        )
+
+    substitutions = source.get("substitutions", {})
+    if substitutions:
+        value = string_unit(source, key)
+        if "%arg" in key:
+            fail(f"{key!r}: substitutions in the key itself are not supported")
+        for name, substitution in substitutions.items():
+            if value.count(f"%#@{name}@") != 1:
+                fail(f"{key!r}: substitution {name!r} referenced more than once")
+            spec = substitution.get("formatSpecifier")
+            if not spec:
+                fail(f"{key!r}: substitution {name!r} without a formatSpecifier")
+            substitution_units = substitution.get("variations", {}).get("plural", {})
+            if not substitution_units:
+                fail(f"{key!r}: substitution {name!r} without plural variations")
+            if any("%#@" in string_unit(u, key) for u in substitution_units.values()):
+                fail(f"{key!r}: nested substitutions are not supported")
+        # Variables bind their argument in order of appearance, so a
+        # positional prefix before the first reference makes the variable
+        # consume the wrong argument; drop those, keep the later ones.
+        first_reference = value.find("%#@")
+        format_key = (
+            POSITIONAL_PREFIX.sub("%", value[:first_reference]) + value[first_reference:]
+        )
+        variables = {
+            name: plural_variable(
+                substitution["variations"]["plural"],
+                substitution["formatSpecifier"],
+                key,
+            )
+            for name, substitution in substitutions.items()
+        }
+        # `%arg` is the authoring form of the variable's own argument; the
+        # runtime needs the real specification.
+        for variable in variables.values():
+            for unit in variable:
+                if unit.startswith("NSString"):
+                    continue
+                variable[unit] = variable[unit].replace(
+                    "%arg", "%" + variable["NSStringFormatValueTypeKey"]
+                )
+        return "plural", (
+            key,
+            {"NSStringLocalizedFormatKey": format_key, **variables},
+        )
+
+    value = source.get("stringUnit", {}).get("value")
+    if value is None:
+        return "skip", None
+    return "plain", (key, value)
+
+
+def main():
+    if len(sys.argv) != 4:
+        fail("usage: compile-xcstrings.py CATALOG.xcstrings SOURCE_LANGUAGE OUTPUT_DIR")
+    catalog_path, language, out_dir = sys.argv[1:]
+    table = catalog_path.rsplit("/", 1)[-1].removesuffix(".xcstrings")
+
+    try:
+        with open(catalog_path, "rb") as f:
+            catalog = json.load(f)
+    except (OSError, json.JSONDecodeError) as error:
+        fail(f"{catalog_path}: {error}")
+
+    plain = {}
+    plural = {}
+    skipped = 0
+    for key, entry in sorted(catalog.get("strings", {}).items()):
+        kind, payload = entry_output(key, entry, language)
+        if kind == "skip":
+            skipped += 1
+        elif kind == "plain":
+            key, value = payload
+            if key in plain or key in plural:
+                fail(f"{key!r}: duplicate key")
+            plain[key] = value
+        elif kind == "plural":
+            key, stringsdict_entry = payload
+            if key in plain or key in plural:
+                fail(f"{key!r}: duplicate key")
+            plural[key] = stringsdict_entry
+        else:
+            fail(f"{key!r}: unknown entry kind {kind!r}")
+
+    with open(f"{out_dir}/{table}.strings", "wb") as f:
+        plistlib.dump(plain, f, fmt=plistlib.FMT_XML)
+    if plural:
+        with open(f"{out_dir}/{table}.stringsdict", "wb") as f:
+            plistlib.dump(plural, f, fmt=plistlib.FMT_XML)
+
+    print(
+        f"compile-xcstrings: {table}: {len(plain)} strings, "
+        f"{len(plural)} plural entries, {skipped} untranslated keys skipped"
+    )
+
+
+if __name__ == "__main__":
+    main()
diff --git a/pkgs/by-name/co/coreeq/package.nix b/pkgs/by-name/co/coreeq/package.nix
new file mode 100644
index 000000000000..289d959ac7f2
--- /dev/null
+++ b/pkgs/by-name/co/coreeq/package.nix
@@ -0,0 +1,119 @@
+{
+  lib,
+  fetchFromGitHub,
+  makeWrapper,
+  open-apple-macros,
+  python3,
+  rcodesign,
+  stdenv,
+  swift,
+  swiftpm,
+}:
+
+let
+  # From CoreEQ.xcodeproj/project.pbxproj (MACOSX_DEPLOYMENT_TARGET); the
+  # engine calls the macOS 14.2 process-tap APIs unguarded.
+  deploymentTarget = "14.2";
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "coreeq";
+  version = "1.10";
+
+  src = fetchFromGitHub {
+    owner = "andreypudov";
+    repo = "core-eq";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-I5cBxui2XkPOjmqJVCWZXiDfE80f0b1t3RwOMLeIAtI=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+    python3
+    rcodesign
+    swift
+    swiftpm
+  ];
+
+  # SDK 27's SwiftUI interfaces declare `@State` and friends as macros whose
+  # plugin (SwiftUIMacros) ships only with Xcode; open-apple-macros
+  # reimplements it. See also the flags in swiftpmFlags.
+  swiftpmFlags = [
+    "-Xswiftc"
+    "-external-plugin-path"
+    "-Xswiftc"
+    "${open-apple-macros}/lib/swift/host/plugins#${open-apple-macros}/libexec/swift/plugins/OpenAppleMacrosServer"
+  ];
+
+  # Adds a Package.swift which replicates from project.pbxproj.
+  postPatch = ''
+    cp ${./Package.swift} Package.swift
+  '';
+
+  dontUseSwiftpmInstall = true;
+  installPhase = ''
+    runHook preInstall
+
+    local binPath app currentProjectVersion
+    binPath="$(swiftpmBinPath)"
+    app="$out/Applications/CoreEQ.app"
+
+    mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources"
+
+    install -m 0755 "$binPath/CoreEQ" "$app/Contents/MacOS/CoreEQ"
+
+    # SwiftPM puts the declared resources in its own bundle next to the
+    # product; the app loads them through Bundle.main, so flatten them into
+    # the bundle the way Xcode does.
+    cp -R "$binPath/CoreEQ_CoreEQ.bundle/Contents/Resources/." "$app/Contents/Resources/"
+
+    printf 'APPL????' > "$app/Contents/PkgInfo"
+
+    # The upstream Info.plist uses Xcode build-setting placeholders.
+    currentProjectVersion="$(
+      sed -n 's/^[[:space:]]*CURRENT_PROJECT_VERSION = \([0-9]*\);/\1/p' \
+        CoreEQ.xcodeproj/project.pbxproj | head -1
+    )"
+    sed \
+      -e "s/\$(EXECUTABLE_NAME)/CoreEQ/g" \
+      -e "s/\$(PRODUCT_BUNDLE_IDENTIFIER)/com.andreypudov.coreeq/g" \
+      -e "s/\$(PRODUCT_NAME)/CoreEQ/g" \
+      -e "s/\$(MARKETING_VERSION)/${finalAttrs.version}/g" \
+      -e "s/\$(CURRENT_PROJECT_VERSION)/$currentProjectVersion/g" \
+      -e "s/\$(MACOSX_DEPLOYMENT_TARGET)/${deploymentTarget}/g" \
+      Config/Info.plist > "$app/Contents/Info.plist"
+
+    # The SwiftPM build system cannot compile String Catalogs without Xcode's
+    # xcstringstool, so the manifest excludes them and they are compiled here.
+    python3 ${./compile-xcstrings.py} \
+      CoreEQ/Resources/Localizable.xcstrings en "$app/Contents/Resources"
+
+    # A bin entry so `nix run` and `nix shell` launch the app; wrapping rather
+    # than symlinking keeps Bundle.main resolving to the bundle.
+    mkdir -p "$out/bin"
+    makeWrapper "$app/Contents/MacOS/CoreEQ" "$out/bin/CoreEQ"
+
+    runHook postInstall
+  '';
+
+  # Sign the complete app rather than each Mach-O independently, so the
+  # bundle's resources are sealed as one valid signature, the way upstream's
+  # `CODE_SIGN_IDENTITY=-` (ad-hoc) Xcode build signs it. Upstream sets no
+  # entitlements and no hardened runtime.
+  postFixup = ''
+    ${lib.getExe rcodesign} sign "$out/Applications/CoreEQ.app"
+  '';
+
+  meta = {
+    description = "System-wide equalizer for macOS";
+    homepage = "https://github.com/andreypudov/core-eq";
+    changelog = "https://github.com/andreypudov/core-eq/blob/v${finalAttrs.version}/docs/releases/${finalAttrs.version}.org";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.eveeifyeve ];
+    mainProgram = "CoreEQ";
+    platforms = lib.platforms.darwin;
+  };
+})
