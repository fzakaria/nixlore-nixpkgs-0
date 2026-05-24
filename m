From: "Admin" <admin@plan.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/85] lmstudio: wrap lms CLI to auto-discover Nix-packaged LM Studio
Date: Sun, 24 May 2026 16:41:11 +0000
Message-ID: <523674.patch.800e4ecfe373@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/800e4ecfe373fdc3913934b1ba369534aeba91c6
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The lms CLI finds LM Studio via ~/.lmstudio/.internal/app-install-location.json,
which is normally written by the GUI installer. In a Nix install this file never
exists, so `lms server start` fails. Wrap the lms binary with a shell script that
ensures the install location file points to the Nix store path before exec'ing
the real binary. Applied to both linux.nix and darwin.nix.

Co-Authored-By: Claude Opus 4.6 (1M context) <noreply@anthropic.com>
---
 pkgs/by-name/lm/lmstudio/darwin.nix | 44 ++++++++++++++++++++++++-
 pkgs/by-name/lm/lmstudio/linux.nix  | 50 +++++++++++++++++++++++++++--
 2 files changed, 91 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lm/lmstudio/darwin.nix b/pkgs/by-name/lm/lmstudio/darwin.nix
index 4d33fba2c077..61252f57e747 100644
--- a/pkgs/by-name/lm/lmstudio/darwin.nix
+++ b/pkgs/by-name/lm/lmstudio/darwin.nix
@@ -10,6 +10,7 @@
   hash,
   passthru,
   lms,
+  jq,
 }:
 stdenv.mkDerivation {
   inherit meta pname version;
@@ -40,7 +41,48 @@ stdenv.mkDerivation {
     substituteInPlace "$indexJs" --replace-quiet "'/Applications'" "'/'"
 
     # lms cli tool — built from source via lms.nix
-    install -m 755 ${lms}/bin/lms $out/bin/
+    install -m 755 ${lms}/bin/lms $out/bin/.lms-unwrapped
+
+    # Wrap lms so it can find the LM Studio app from the Nix store.
+    # The lms CLI discovers LM Studio via ~/.lmstudio/.internal/app-install-location.json.
+    # When LM Studio is installed via Nix this file does not exist, so lms cannot find
+    # or start the daemon.  The wrapper ensures the file points to the Nix-packaged app.
+    cat > $out/bin/lms <<'WRAPPER'
+#!/bin/sh
+# Determine LM Studio home the same way the JS code does
+if [ -f "$HOME/.lmstudio-home-pointer" ]; then
+  LMSTUDIO_HOME=$(cat "$HOME/.lmstudio-home-pointer")
+elif [ -d "$HOME/.cache/lm-studio" ]; then
+  LMSTUDIO_HOME="$HOME/.cache/lm-studio"
+else
+  LMSTUDIO_HOME="$HOME/.lmstudio"
+fi
+
+install_file="$LMSTUDIO_HOME/.internal/app-install-location.json"
+
+# Only write if the file is missing or points to a non-existent path
+needs_update=0
+if [ ! -f "$install_file" ]; then
+  needs_update=1
+elif ! @jq@ -e '.path' "$install_file" >/dev/null 2>&1; then
+  needs_update=1
+elif [ ! -e "$(@jq@ -r '.path' "$install_file")" ]; then
+  needs_update=1
+fi
+
+if [ "$needs_update" = 1 ]; then
+  mkdir -p "$(dirname "$install_file")"
+  printf '{"path":"%s","argv":[],"cwd":"%s"}\n' "@lm_studio@" "@bindir@" > "$install_file"
+fi
+
+exec @lms_unwrapped@ "$@"
+WRAPPER
+    substituteInPlace $out/bin/lms \
+      --replace-fail '@jq@' '${jq}/bin/jq' \
+      --replace-fail '@lm_studio@' "$out/Applications/LM Studio.app/Contents/MacOS/LM Studio" \
+      --replace-fail '@bindir@' "$out/Applications/LM Studio.app/Contents/MacOS" \
+      --replace-fail '@lms_unwrapped@' "$out/bin/.lms-unwrapped"
+    chmod 755 $out/bin/lms
 
     # Re-sign the app bundle after patching, otherwise macOS reports it as damaged
     # Re-sign every Mach-O in the bundle so macOS doesn't flag it as damaged.
diff --git a/pkgs/by-name/lm/lmstudio/linux.nix b/pkgs/by-name/lm/lmstudio/linux.nix
index a094716d147f..5f372f665caa 100644
--- a/pkgs/by-name/lm/lmstudio/linux.nix
+++ b/pkgs/by-name/lm/lmstudio/linux.nix
@@ -11,6 +11,7 @@
   passthru,
   graphicsmagick,
   lms,
+  jq,
 }:
 let
   src = fetchurl { inherit url hash; };
@@ -50,8 +51,53 @@ appimageTools.wrapType2 {
       --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=lm-studio'
 
     # lms cli tool — built from source via lms.nix
-    install -m 755 ${lms}/bin/lms $out/bin/
+    install -m 755 ${lms}/bin/lms $out/bin/.lms-unwrapped
 
-    patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" $out/bin/lms
+    patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" \
+    --set-rpath "${lib.getLib stdenv.cc.cc}/lib:${lib.getLib stdenv.cc.cc}/lib64:$out/lib:${
+      lib.makeLibraryPath [ (lib.getLib stdenv.cc.cc) ]
+    }" $out/bin/.lms-unwrapped
+
+    # Wrap lms so it can find the LM Studio binary from the Nix store.
+    # The lms CLI discovers LM Studio via ~/.lmstudio/.internal/app-install-location.json
+    # (or ~/.cache/lm-studio/.internal/app-install-location.json).  When LM Studio is
+    # installed via Nix this file does not exist, so lms cannot find or start the daemon.
+    # The wrapper ensures the file points to the Nix-packaged lm-studio binary.
+    cat > $out/bin/lms <<'WRAPPER'
+#!/bin/sh
+# Determine LM Studio home the same way the JS code does
+if [ -f "$HOME/.lmstudio-home-pointer" ]; then
+  LMSTUDIO_HOME=$(cat "$HOME/.lmstudio-home-pointer")
+elif [ -d "$HOME/.cache/lm-studio" ]; then
+  LMSTUDIO_HOME="$HOME/.cache/lm-studio"
+else
+  LMSTUDIO_HOME="$HOME/.lmstudio"
+fi
+
+install_file="$LMSTUDIO_HOME/.internal/app-install-location.json"
+
+# Only write if the file is missing or points to a non-existent path
+needs_update=0
+if [ ! -f "$install_file" ]; then
+  needs_update=1
+elif ! @jq@ -e '.path' "$install_file" >/dev/null 2>&1; then
+  needs_update=1
+elif [ ! -e "$(@jq@ -r '.path' "$install_file")" ]; then
+  needs_update=1
+fi
+
+if [ "$needs_update" = 1 ]; then
+  mkdir -p "$(dirname "$install_file")"
+  printf '{"path":"%s","argv":[],"cwd":"%s"}\n' "@lm_studio@" "@bindir@" > "$install_file"
+fi
+
+exec @lms_unwrapped@ "$@"
+WRAPPER
+    substituteInPlace $out/bin/lms \
+      --replace-fail '@jq@' '${jq}/bin/jq' \
+      --replace-fail '@lm_studio@' "$out/bin/lm-studio" \
+      --replace-fail '@bindir@' "$out/bin" \
+      --replace-fail '@lms_unwrapped@' "$out/bin/.lms-unwrapped"
+    chmod 755 $out/bin/lms
   '';
 }
