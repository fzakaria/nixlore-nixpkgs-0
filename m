From: "0x4bs3nt" <hi@4bs3nt.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] zen-browser-unwrapped: enable all locales and extended PGO corpus
Date: Sat, 24 Oct 2026 15:55:25 +0000
Message-ID: <578360.patch.fd0abda34439@nixpkgs.nixlore.dev>
In-Reply-To: <578360@nixpkgs.nixlore.dev>
References: <578360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578360/commits/fd0abda34439186d136accab9cfa3f9327a2c99d
X-GitHub-Login: 0x4bs3nt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Include all 41 upstream locales to close the language-support gap.

Use Firefox's pinned JetStream corpus for extended PGO training to
match upstream's corpus configuration. Track its revision and hash
in the update script

Assisted-by: Codex (GPT-6)
---
 .../ze/zen-browser-unwrapped/package.nix      | 201 +++++++++++++-----
 .../ze/zen-browser-unwrapped/update.sh        |  14 +-
 2 files changed, 162 insertions(+), 53 deletions(-)

diff --git a/pkgs/by-name/ze/zen-browser-unwrapped/package.nix b/pkgs/by-name/ze/zen-browser-unwrapped/package.nix
index dd853aaadbcf..ae6cc5f60468 100644
--- a/pkgs/by-name/ze/zen-browser-unwrapped/package.nix
+++ b/pkgs/by-name/ze/zen-browser-unwrapped/package.nix
@@ -17,6 +17,8 @@
 let
   version = "1.23.4b";
   firefoxVersion = "158.0.1";
+  firefoxL10nRev = "c44df40e05db615d5ab810f916ecd415714b4a55";
+  pgoCorpusRev = "3967678fa8ab98d847ab33cf3728dba726fa854b";
 
   zenSource = fetchFromGitHub {
     owner = "zen-browser";
@@ -30,6 +32,19 @@ let
     hash = "sha256-tb7/VfpzoppnSoZ9pZIvXXaZ9R41Hmu+RAX8xLpVqCQ=";
   };
 
+  firefoxL10n = fetchFromGitHub {
+    owner = "mozilla-l10n";
+    repo = "firefox-l10n";
+    rev = firefoxL10nRev;
+    hash = "sha256-QuYvYpx5whD5sSXWUFs30WX96NK3/DYVl/hZwCqA17U=";
+  };
+
+  # Matches pgo-extended-corpus in Firefox's taskcluster/kinds/fetch/benchmarks.yml.
+  pgoCorpus = fetchurl {
+    url = "https://github.com/WebKit/JetStream/archive/${pgoCorpusRev}.tar.gz";
+    hash = "sha256-1i6dwirmtSs9Rnp/vUVon7t33dV6T9VkIsD/sCLU+e4=";
+  };
+
   ffprefs = rustPlatform.buildRustPackage {
     pname = "zen-browser-ffprefs";
     inherit version;
@@ -67,6 +82,7 @@ let
       jq -e \
         '.version.version == "${firefoxVersion}" and .brands.release.release.displayVersion == "${version}"' \
         surfer.json
+      test "$(cat build/firefox-cache/l10n-last-commit-hash)" = "${firefoxL10nRev}"
 
       mkdir engine
       tar -xf ${firefoxSource} -C engine --strip-components=1
@@ -76,6 +92,28 @@ let
       npm exec -- surfer import
       python scripts/update_en_US_packs.py
 
+      # Match upstream's language preparation using the pinned Mozilla translations.
+      python - <<'PY'
+      import shutil
+      import sys
+      from pathlib import Path
+
+      sys.path.insert(0, "scripts")
+      from copy_language_pack import copy_browser_locales, get_language_code
+
+      locales = []
+      for language in Path("locales/supported-languages").read_text().split():
+          locale = get_language_code(language)
+          shutil.copytree(
+              Path("${firefoxL10n}") / locale,
+              Path("locales") / language,
+              dirs_exist_ok=True,
+          )
+          copy_browser_locales(language)
+          locales.append(locale)
+      Path("engine/browser/locales/zen-locales").write_text(" ".join(locales) + "\n")
+      PY
+
       # Surfer normally writes these during compilation, which buildMozillaMach handles.
       for file in version.txt version_display.txt; do
         echo ${version} > engine/browser/config/$file
@@ -96,56 +134,115 @@ let
     dontFixup = true;
   };
 in
-(buildMozillaMach {
-  pname = "zen-browser";
-  version = firefoxVersion;
-  packageVersion = version;
-  applicationName = "Zen";
-  binaryName = "zen";
-  branding = "browser/branding/release";
-  src = preparedSource;
-
-  extraConfigureFlags = [
-    "--with-app-basename=Zen"
-    "--enable-update-channel=release"
-  ];
-
-  extraPreConfigure = ''
-    # Match upstream's compile-time telemetry setting as well as its preferences.
-    export MOZ_TELEMETRY_REPORTING=
-
-    # Zen uses the underlying Firefox version for extension compatibility and blocklists.
-    export ZEN_FIREFOX_VERSION=${firefoxVersion}
-  '';
-
-  tests = { inherit (nixosTests) zen-browser; };
-  updateScript = ./update.sh;
-
-  extraPassthru = {
-    inherit
-      ffprefs
-      firefoxSource
-      firefoxVersion
-      zenSource
-      ;
-  };
-
-  meta = {
-    description = "Firefox-based browser with vertical tabs and workspaces";
-    homepage = "https://zen-browser.app/";
-    changelog = "https://github.com/zen-browser/desktop/releases/tag/${version}";
-    license = lib.licenses.mpl20;
-    maintainers = [ lib.maintainers._0x4bs3nt ];
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
+(
+  (buildMozillaMach {
+    pname = "zen-browser";
+    version = firefoxVersion;
+    packageVersion = version;
+    applicationName = "Zen";
+    binaryName = "zen";
+    branding = "browser/branding/release";
+    src = preparedSource;
+
+    extraConfigureFlags = [
+      "--with-app-basename=Zen"
+      "--enable-update-channel=release"
     ];
-    mainProgram = "zen";
-  };
-}).override
-  {
-    enableAddonSigning = false;
-    enableAddonSideload = true;
-    enableCrashReporter = false;
-    enableDataReporting = false;
-  }
+
+    extraPreConfigure = ''
+      # Match upstream's compile-time telemetry setting as well as its preferences.
+      export MOZ_TELEMETRY_REPORTING=
+
+      # Zen uses the underlying Firefox version for extension compatibility and blocklists.
+      export ZEN_FIREFOX_VERSION=${firefoxVersion}
+
+      configureFlagsArray+=("--with-l10n-base=$PWD/browser/locales")
+    '';
+
+    tests = { inherit (nixosTests) zen-browser; };
+    updateScript = ./update.sh;
+
+    extraPassthru = {
+      inherit
+        ffprefs
+        firefoxL10n
+        firefoxL10nRev
+        firefoxSource
+        firefoxVersion
+        pgoCorpus
+        pgoCorpusRev
+        zenSource
+        ;
+    };
+
+    meta = {
+      description = "Firefox-based browser with vertical tabs and workspaces";
+      homepage = "https://zen-browser.app/";
+      changelog = "https://github.com/zen-browser/desktop/releases/tag/${version}";
+      license = lib.licenses.mpl20;
+      maintainers = [ lib.maintainers._0x4bs3nt ];
+      platforms = [
+        "x86_64-linux"
+        "aarch64-linux"
+      ];
+      mainProgram = "zen";
+    };
+  }).override
+    {
+      enableAddonSigning = false;
+      enableAddonSideload = true;
+      enableCrashReporter = false;
+      enableDataReporting = false;
+    }
+).overrideAttrs
+  (old: {
+    profilingPhase = lib.optionalString (old.profilingPhase != "") (
+      assert lib.hasInfix "./mach python ./build/pgo/profileserver.py" old.profilingPhase;
+      ''
+        # Use the same extended training corpus as upstream's Linux release build.
+        ./mach python - <<'PY'
+        import base64
+        import yaml
+
+        with open("taskcluster/kinds/fetch/benchmarks.yml") as manifest:
+            corpus = yaml.safe_load(manifest)["pgo-extended-corpus"]["fetch"]
+        assert corpus["url"] == "${pgoCorpus.url}"
+        assert "sha256-" + base64.b64encode(bytes.fromhex(corpus["sha256"])).decode() == "${pgoCorpus.outputHash}"
+        PY
+
+        mkdir -p "$TMPDIR/pgo-extended-corpus/JetStream"
+        tar -xf ${pgoCorpus} -C "$TMPDIR/pgo-extended-corpus/JetStream" --strip-components=1
+      ''
+      +
+        lib.replaceStrings
+          [ "./mach python ./build/pgo/profileserver.py" ]
+          [ "./mach python ./build/pgo/profileserver.py --extended-corpus \"$TMPDIR/pgo-extended-corpus\"" ]
+          old.profilingPhase
+    );
+
+    preInstall = ''
+      # Preserve the locale list when the shared builder's install target repackages.
+      export MOZ_CHROME_MULTILOCALE="$(cat browser/locales/zen-locales)"
+      MOZ_AUTOMATION=1 ./mach package-multi-locale --locales $MOZ_CHROME_MULTILOCALE
+    ''
+    + old.preInstall;
+
+    installCheckPhase = old.installCheckPhase + ''
+      PYTHONPATH=python/mozbuild python - "$out/lib/zen" <<'PY'
+      import sys
+      from pathlib import Path
+      from mozpack.mozjar import JarReader
+
+      expected = set(Path("browser/locales/zen-locales").read_text().split()) | {"en-US"}
+      for archive in ("omni.ja", "browser/omni.ja"):
+          jar = JarReader(str(Path(sys.argv[1]) / archive))
+          actual = {
+              entry.filename.split("/")[1]
+              for entry in jar
+              if entry.filename.startswith("localization/")
+          }
+          assert actual == expected, (archive, expected - actual, actual - expected)
+      print(f"Verified all {len(expected)} locales in both installed resource archives")
+      PY
+    '';
+  })
diff --git a/pkgs/by-name/ze/zen-browser-unwrapped/update.sh b/pkgs/by-name/ze/zen-browser-unwrapped/update.sh
index 550eac207ece..d4b1e3986d65 100755
--- a/pkgs/by-name/ze/zen-browser-unwrapped/update.sh
+++ b/pkgs/by-name/ze/zen-browser-unwrapped/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p common-updater-scripts curl jq nix-update
+#!nix-shell -i bash -p common-updater-scripts curl jq nix-update yq-go
 
 set -euo pipefail
 
@@ -25,5 +25,17 @@ firefoxVersion=$(jq -er .version.version "$sourcePath/surfer.json")
 update-source-version "$attribute" "$firefoxVersion" \
   --version-key=firefoxVersion --source-key=firefoxSource --file="$packageFile"
 
+firefoxL10nRev=$(cat "$sourcePath/build/firefox-cache/l10n-last-commit-hash")
+update-source-version "$attribute" "$firefoxL10nRev" \
+  --version-key=firefoxL10nRev --source-key=firefoxL10n --file="$packageFile"
+
+firefoxSource=$(nix-build --no-out-link -A "$attribute.firefoxSource")
+pgoCorpusUrl=$(tar -xOf "$firefoxSource" --wildcards '*/taskcluster/kinds/fetch/benchmarks.yml' \
+  | yq -er '.["pgo-extended-corpus"].fetch.url')
+pgoCorpusRev=${pgoCorpusUrl##*/}
+pgoCorpusRev=${pgoCorpusRev%.tar.gz}
+update-source-version "$attribute" "$pgoCorpusRev" \
+  --version-key=pgoCorpusRev --source-key=pgoCorpus --file="$packageFile"
+
 nix-update --version=skip --no-src --override-filename "$packageFile" "$attribute.ffprefs"
 nix-update --version=skip --no-src --override-filename "$packageFile" "$attribute.src"
