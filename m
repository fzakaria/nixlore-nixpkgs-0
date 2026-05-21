From: "beeelias" <eliash@beecorp.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] antigravity-cli: add strictDeps and __structuredAttrs
Date: Thu, 21 May 2026 23:55:17 +0000
Message-ID: <522841.patch.85996fda0c5f@nixpkgs.nixlore.dev>
In-Reply-To: <522841@nixpkgs.nixlore.dev>
References: <522841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522841/commits/85996fda0c5fa99327f1af9b2ef88d34bc47acf5
X-GitHub-Login: beeelias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antigravity-cli/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/an/antigravity-cli/package.nix b/pkgs/by-name/an/antigravity-cli/package.nix
index c15114ae3c9f..d25284348e1c 100644
--- a/pkgs/by-name/an/antigravity-cli/package.nix
+++ b/pkgs/by-name/an/antigravity-cli/package.nix
@@ -40,6 +40,9 @@ stdenv.mkDerivation {
 
   sourceRoot = ".";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     autoPatchelfHook
   ];
@@ -53,13 +56,13 @@ stdenv.mkDerivation {
 
   installPhase = ''
     runHook preInstall
-    install -Dm755 antigravity $out/bin/antigravity
-    ln -s antigravity $out/bin/agy
+    install -Dm755 antigravity "$out/bin/antigravity"
+    ln -s antigravity "$out/bin/agy"
     runHook postInstall
   '';
 
   meta = {
-    description = "Google's agentic development platform CLI, bringing multi-step reasoning and tool calling to the terminal";
+    description = "Google's agentic development platform CLI";
     homepage = "https://antigravity.google";
     license = lib.licenses.unfree;
     mainProgram = "antigravity";
@@ -69,6 +72,6 @@ stdenv.mkDerivation {
       "x86_64-darwin"
       "x86_64-linux"
     ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    sourceProvenance = with lib.sourceTypes; [binaryNativeCode];
   };
 }
