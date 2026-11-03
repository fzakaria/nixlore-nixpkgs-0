From: "James Ward" <james@jamesward.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kiro-cli: 2.35.1 -> 3.3.0
Date: Tue, 03 Nov 2026 22:51:08 +0000
Message-ID: <582864.patch.26a783a6841a@nixpkgs.nixlore.dev>
In-Reply-To: <582864@nixpkgs.nixlore.dev>
References: <582864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582864/commits/26a783a6841addab2ad62a5303d8602771798daf
X-GitHub-Login: jamesward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ki/kiro-cli-unwrapped/package.nix | 59 +++++++------------
 pkgs/by-name/ki/kiro-cli-unwrapped/update.sh  |  4 +-
 pkgs/by-name/ki/kiro-cli/package.nix          |  6 +-
 3 files changed, 25 insertions(+), 44 deletions(-)

diff --git a/pkgs/by-name/ki/kiro-cli-unwrapped/package.nix b/pkgs/by-name/ki/kiro-cli-unwrapped/package.nix
index 3e55ef19aa02..09daa3ce866d 100644
--- a/pkgs/by-name/ki/kiro-cli-unwrapped/package.nix
+++ b/pkgs/by-name/ki/kiro-cli-unwrapped/package.nix
@@ -3,57 +3,52 @@
   stdenv,
   fetchurl,
   autoPatchelfHook,
-  undmg,
   versionCheckHook,
-  xz,
-  bzip2,
 }:
 
-# The raw upstream binaries, autoPatchelf'd so kiro-cli itself runs on NixOS.
+# The raw upstream binary, autoPatchelf'd so kiro-cli itself runs on NixOS.
 # This is enough for --version/--help and most of the CLI. The one thing it
-# does NOT fix is the new TUI: on first `--tui` run kiro-cli-chat extracts an
+# does NOT fix is the new TUI: on first `--tui` run kiro-cli extracts an
 # embedded, generic-glibc `bun` (interpreter /lib64/ld-linux-x86-64.so.2) to
 # ~/.local/share/kiro-cli/ and exec()s it, which fails on NixOS (#516857).
 # That is handled by the kiro-cli package, which wraps this one in an FHS env.
 stdenv.mkDerivation (finalAttrs: {
   pname = "kiro-cli-unwrapped";
-  version = "2.35.1";
+  version = "3.3.0";
 
   __structuredAttrs = true;
 
   src =
+    let
+      # Since 3.0, macOS ships as a single universal tarball.
+      darwin = fetchurl {
+        url = "https://desktop-release.q.us-east-1.amazonaws.com/${finalAttrs.version}/kirocli-universal-darwin.tar.gz";
+        hash = "sha256-PXOKl/HAwYHQD2YCnpkddu++I3SNIxHrdfIFyLnJx5c=";
+      };
+    in
     {
       x86_64-linux = fetchurl {
         url = "https://desktop-release.q.us-east-1.amazonaws.com/${finalAttrs.version}/kirocli-x86_64-linux.tar.gz";
-        hash = "sha256-tOyPYcRm2/sGtzly+nRvT5a/Gavi1DB6882Yi951G1Y=";
+        hash = "sha256-uIFCqgJ4lQSsd/327oKfD0vcnOLl3QzHMIThBQA8j8M=";
       };
       aarch64-linux = fetchurl {
         url = "https://desktop-release.q.us-east-1.amazonaws.com/${finalAttrs.version}/kirocli-aarch64-linux.tar.gz";
-        hash = "sha256-kz1T7SY2xQNft3XnJfc5h4iOezmKC9sJpLXwNbfgv0A=";
-      };
-      aarch64-darwin = fetchurl {
-        url = "https://desktop-release.q.us-east-1.amazonaws.com/${finalAttrs.version}/Kiro%20CLI.dmg";
-        hash = "sha256-Zb0T3UsBO99S9wyvmw03BrxKbCPZ89awaSZU02Mq7+w=";
+        hash = "sha256-GHIPfcU2hImxZziMJ8R2gIkgMmGcT20JnP3cF2EeA54=";
       };
+      aarch64-darwin = darwin;
     }
     .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
 
-  sourceRoot = if stdenv.hostPlatform.isDarwin then "Kiro CLI.app" else "kirocli";
+  sourceRoot = "kirocli";
 
   strictDeps = true;
 
-  nativeBuildInputs =
-    lib.optionals stdenv.hostPlatform.isLinux [
-      autoPatchelfHook
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      undmg
-    ];
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    autoPatchelfHook
+  ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     stdenv.cc.cc.lib
-    xz
-    bzip2
   ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
@@ -62,25 +57,11 @@ stdenv.mkDerivation (finalAttrs: {
   dontConfigure = true;
   dontBuild = true;
 
+  # Since 3.0, upstream ships a single standalone `kiro-cli` binary on every
+  # platform (kiro-cli-chat and kiro-cli-term are gone).
   installPhase = ''
     runHook preInstall
-  ''
-  + lib.optionalString stdenv.hostPlatform.isLinux ''
-    install -Dm755 bin/kiro-cli      -t $out/bin
-    install -Dm755 bin/kiro-cli-chat -t $out/bin
-    install -Dm755 bin/kiro-cli-term -t $out/bin
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir -p $out/bin $out/Applications
-    cp -r "../Kiro CLI.app" "$out/Applications/"
-    ln -s "$out/Applications/Kiro CLI.app/Contents/MacOS/kiro-cli" $out/bin/kiro-cli
-    for bin in kiro-cli-chat kiro-cli-term; do
-      if [[ -e "$out/Applications/Kiro CLI.app/Contents/MacOS/$bin" ]]; then
-        ln -s "$out/Applications/Kiro CLI.app/Contents/MacOS/$bin" "$out/bin/$bin"
-      fi
-    done
-  ''
-  + ''
+    install -Dm755 bin/kiro-cli -t $out/bin
     runHook postInstall
   '';
 
diff --git a/pkgs/by-name/ki/kiro-cli-unwrapped/update.sh b/pkgs/by-name/ki/kiro-cli-unwrapped/update.sh
index bedf83491dfc..23a6c094a00b 100755
--- a/pkgs/by-name/ki/kiro-cli-unwrapped/update.sh
+++ b/pkgs/by-name/ki/kiro-cli-unwrapped/update.sh
@@ -30,7 +30,7 @@ get_linux_hash() {
 get_darwin_hash() {
     echo "$manifest" | jq -r '
         .packages[] |
-        select(.os == "macos" and .fileType == "dmg") |
+        select(.os == "macos" and .fileType == "tarGz") |
         .sha256
     '
 }
@@ -63,7 +63,7 @@ echo "darwin hash: $darwin_hash"
 # Get current hashes from package.nix
 current_x86_hash=$(grep -A2 'x86_64-linux = fetchurl' "$PACKAGE_NIX" | grep -Po 'hash = "\K[^"]+')
 current_aarch64_hash=$(grep -A2 'aarch64-linux = fetchurl' "$PACKAGE_NIX" | grep -Po 'hash = "\K[^"]+')
-current_darwin_hash=$(grep -A2 'aarch64-darwin = fetchurl' "$PACKAGE_NIX" | grep -Po 'hash = "\K[^"]+')
+current_darwin_hash=$(grep -A2 ' darwin = fetchurl' "$PACKAGE_NIX" | grep -Po 'hash = "\K[^"]+')
 
 # Update version and hashes
 sed -i "s|version = \"$current_version\"|version = \"$latest_version\"|" "$PACKAGE_NIX"
diff --git a/pkgs/by-name/ki/kiro-cli/package.nix b/pkgs/by-name/ki/kiro-cli/package.nix
index 4c09874bac07..b6972fdb1fbc 100644
--- a/pkgs/by-name/ki/kiro-cli/package.nix
+++ b/pkgs/by-name/ki/kiro-cli/package.nix
@@ -19,7 +19,7 @@ let
   # All of kiro-cli's user-facing commands run inside one minimal FHS sandbox.
   # The sandbox provides a standard /lib64/ld-linux-x86-64.so.2 plus libgcc_s/
   # libstdc++ (via stdenv.cc.cc.lib), so the generic-glibc `bun` that
-  # kiro-cli-chat extracts at runtime just works — no binary patching of the
+  # kiro-cli extracts at runtime just works — no binary patching of the
   # extracted asset, and no build-time execution of the tool.
   #
   # buildFHSEnv provides a single entry point per environment, so instead of
@@ -56,7 +56,7 @@ let
       mkdir -p $out/libexec/kiro-cli
       mv $out/bin/kiro-cli $out/libexec/kiro-cli/kiro-cli-wrapper
 
-      for command in kiro-cli kiro-cli-chat kiro-cli-term; do
+      for command in kiro-cli; do
         makeWrapper "$out/libexec/kiro-cli/kiro-cli-wrapper" "$out/bin/$command" \
           --add-flags "$command"
       done
@@ -78,7 +78,7 @@ let
     };
   };
 in
-# Darwin ships a normal .app bundle with no embedded-bun problem, so it needs
+# Darwin has no embedded-bun/glibc problem, so it needs
 # no FHS sandbox; hand back the unwrapped derivation under the public name.
 if stdenv.hostPlatform.isLinux then
   fhsenv
