From: "GoblinKing" <goblinking_f@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] trae: init at 2.3.17433
Date: Tue, 07 Apr 2026 20:03:11 +0000
Message-ID: <507709.patch.f418548caf09@nixpkgs.nixlore.dev>
In-Reply-To: <507709@nixpkgs.nixlore.dev>
References: <507709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507709/commits/f418548caf093deaef9f131eefb77126168f53bc
X-GitHub-Login: goblinkingdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trae/package.nix  | 100 ++++++++++++++++++++++++++++++
 pkgs/by-name/tr/trae/sources.json |  22 +++++++
 2 files changed, 122 insertions(+)
 create mode 100644 pkgs/by-name/tr/trae/package.nix
 create mode 100644 pkgs/by-name/tr/trae/sources.json

diff --git a/pkgs/by-name/tr/trae/package.nix b/pkgs/by-name/tr/trae/package.nix
new file mode 100644
index 000000000000..d395d5a44061
--- /dev/null
+++ b/pkgs/by-name/tr/trae/package.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  stdenv,
+  buildVscode,
+  fetchurl,
+  dpkg,
+  undmg,
+  bash,
+  commandLineArgs ? "",
+  useVSCodeRipgrep ? stdenv.hostPlatform.isDarwin,
+}:
+
+let
+  inherit (stdenv) hostPlatform;
+  finalCommandLineArgs = "--update=false " + commandLineArgs;
+
+  sourcesJson = lib.importJSON ./sources.json;
+  sources = lib.mapAttrs (
+    _: info:
+    fetchurl {
+      inherit (info) url hash;
+    }
+  ) sourcesJson.sources;
+
+  source = sources.${hostPlatform.system};
+in
+(buildVscode rec {
+  inherit useVSCodeRipgrep;
+  inherit (sourcesJson) version vscodeVersion;
+  commandLineArgs = finalCommandLineArgs;
+
+  pname = "trae";
+  executableName = "trae";
+  longName = "Trae";
+  shortName = "trae";
+  libraryName = "trae";
+  iconName = "trae";
+
+  src =
+    if hostPlatform.isLinux then
+      stdenv.mkDerivation {
+        name = "${pname}-source-${version}";
+        src = source;
+        nativeBuildInputs = [ dpkg ];
+        unpackPhase = ''
+          dpkg-deb --fsys-tarfile $src | tar -x --no-same-permissions --no-same-owner
+        '';
+        installPhase = "mkdir -p $out && cp -r usr/share/trae/* $out";
+      }
+    else
+      source;
+
+  # unpack DMG
+  extraNativeBuildInputs = lib.optionals hostPlatform.isDarwin [ undmg ];
+
+  sourceExecutableName = "trae";
+
+  sourceRoot = if hostPlatform.isLinux then "${pname}-source-${version}" else "Trae.app";
+
+  updateScript = null;
+
+  tests = { };
+
+  # Editing the `trae` binary within the app bundle causes the bundle's signature
+  # to be invalidated, which prevents launching starting with macOS Ventura, because Trae is notarized.
+  # See https://eclecticlight.co/2022/06/17/app-security-changes-coming-in-ventura/ for more information.
+  dontFixup = stdenv.hostPlatform.isDarwin;
+
+  meta = {
+    description = "Adaptive AI-powered IDE by ByteDance featuring intelligent Builder";
+    homepage = "https://www.trae.ai/";
+    changelog = "https://www.trae.ai/changelog";
+    license = lib.licenses.unfree;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = with lib.maintainers; [ goblinkingdev ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ]
+    ++ lib.platforms.darwin;
+    mainProgram = "trae";
+  };
+}).overrideAttrs
+  (oldAttrs: {
+    autoPatchelfIgnoreMissingDeps = (oldAttrs.autoPatchelfIgnoreMissingDeps or [ ]) ++ [
+      "libc.musl-x86_64.so.1"
+    ];
+    postPatch = ''
+      target="resources/app/node_modules/@vscode/sudo-prompt/index.js"
+      if [ -f "$target" ]; then
+        substituteInPlace "$target" \
+          --replace-fail "/usr/bin/pkexec" "/run/wrappers/bin/pkexec" \
+          --replace-fail "/bin/bash" "${lib.getExe bash}"
+      fi
+    '';
+    preFixup = (oldAttrs.preFixup or "") + ''
+      find $out -name "*.musl.node" -delete
+      find $out -name "*musl*" -type d -exec rm -rf {} +
+    '';
+  })
diff --git a/pkgs/by-name/tr/trae/sources.json b/pkgs/by-name/tr/trae/sources.json
new file mode 100644
index 000000000000..345c94bbc0d0
--- /dev/null
+++ b/pkgs/by-name/tr/trae/sources.json
@@ -0,0 +1,22 @@
+{
+  "version": "2.3.17433",
+  "vscodeVersion": "1.107.1",
+  "sources": {
+    "x86_64-linux": {
+      "url": "https://lf-cdn.trae.ai/obj/trae-ai-us/pkg/app/releases/stable/2.3.17433/linux/Trae-linux-x64.deb",
+      "hash": "sha256-KznVuafsXvocHmEX8keVQbfTwIcXNYZSqJ9imUpEiz4="
+    },
+    "aarch64-linux": {
+      "url": "https://lf-cdn.trae.ai/obj/trae-ai-us/pkg/app/releases/stable/2.3.17433/linux/Trae-linux-arm64.deb",
+      "hash": "sha256-7IeZ4PEvkQ3RC7Ec2bgJ9amISUfXxtorzW7qdB+p3eE="
+    },
+    "x86_64-darwin": {
+      "url": "https://lf-cdn.trae.ai/obj/trae-ai-us/pkg/app/releases/stable/2.3.17433/darwin/Trae-darwin-x64.dmg",
+      "hash": "sha256-J+5hbayhTwOcjh9/VSLFWxEwMh9ky7Pq4cWPro1QoC0="
+    },
+    "aarch64-darwin": {
+      "url": "https://lf-cdn.trae.ai/obj/trae-ai-us/pkg/app/releases/stable/2.3.17433/darwin/Trae-darwin-arm64.dmg",
+      "hash": "sha256-tSJWoebE6iMJLTtBHDisKdGQ+VvD8RjEbUagehFU7HM="
+    }
+  }
+}
