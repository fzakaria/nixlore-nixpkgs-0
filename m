From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-code: default to darwin system certificate bundle
Date: Tue, 27 Oct 2026 19:12:42 +0000
Message-ID: <579756.patch.954fbba7f372@nixpkgs.nixlore.dev>
In-Reply-To: <579756@nixpkgs.nixlore.dev>
References: <579756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579756/commits/954fbba7f3724829bd72b34b8276107870109f93
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: OpenAI GPT-6.1 Sol medium in OpenCode/2.1.1
---
 pkgs/by-name/cl/claude-code/package.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
index e111e98a5014..eff29ae15f31 100644
--- a/pkgs/by-name/cl/claude-code/package.nix
+++ b/pkgs/by-name/cl/claude-code/package.nix
@@ -6,7 +6,7 @@
   lib,
   stdenvNoCC,
   fetchurl,
-  makeBinaryWrapper,
+  makeShellWrapper,
   autoPatchelfHook,
   alsa-lib,
   procps,
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
   dontStrip = true;
 
   nativeBuildInputs = [
-    makeBinaryWrapper
+    makeShellWrapper
     zstd
   ]
   ++ lib.optionals stdenv.hostPlatform.isElf [ autoPatchelfHook ];
@@ -59,7 +59,16 @@ stdenv.mkDerivation (finalAttrs: {
       --set DISABLE_INSTALLATION_CHECKS 1 \
       --set USE_BUILTIN_RIPGREP 0 \
       --set-default CLAUDE_CODE_CERT_STORE system \
-      ${lib.optionalString stdenv.hostPlatform.isLinux ''
+      ${
+        # darwin reads from the keychain but not the provided roots from there. default to re-using nix's certs
+        lib.optionalString stdenv.hostPlatform.isDarwin ''
+          --run ${lib.escapeShellArg ''
+            if [ -z "''${NODE_EXTRA_CA_CERTS:-}" ] && [ -n "''${NIX_SSL_CERT_FILE:-}" ]; then
+              export NODE_EXTRA_CA_CERTS="$NIX_SSL_CERT_FILE"
+            fi
+          ''} \
+        ''
+      }${lib.optionalString stdenv.hostPlatform.isLinux ''
         --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ alsa-lib ]} \
       ''}--prefix PATH : ${
         lib.makeBinPath (
