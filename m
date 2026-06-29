From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] buildFishPlugin: use writable tmp dir home hook
Date: Mon, 29 Jun 2026 10:19:59 +0000
Message-ID: <536604.patch.f9ca6dfff1da@nixpkgs.nixlore.dev>
In-Reply-To: <536604@nixpkgs.nixlore.dev>
References: <536604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536604/commits/f9ca6dfff1da505cba762266861a64818d67f9fb
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/build-fish-plugin.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/shells/fish/plugins/build-fish-plugin.nix b/pkgs/shells/fish/plugins/build-fish-plugin.nix
index 70597c2441ee..350f7f41cd17 100644
--- a/pkgs/shells/fish/plugins/build-fish-plugin.nix
+++ b/pkgs/shells/fish/plugins/build-fish-plugin.nix
@@ -3,6 +3,7 @@
   lib,
   writeScript,
   wrapFish,
+  writableTmpDirAsHomeHook,
 }:
 lib.extendMkDerivation {
   constructDrv = stdenv.mkDerivation;
@@ -60,6 +61,7 @@ lib.extendMkDerivation {
       inherit doCheck;
 
       nativeCheckInputs = [
+        writableTmpDirAsHomeHook
         (wrapFish {
           pluginPkgs = checkPlugins;
           functionDirs = checkFunctionDirs;
@@ -68,7 +70,6 @@ lib.extendMkDerivation {
       ++ nativeCheckInputs;
 
       checkPhase = ''
-        export HOME=$(mktemp -d)  # fish wants a writable home
         fish "${writeScript "${finalAttrs.name}-test" checkPhase}"
       '';
     };
