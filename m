From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] level-zero: enable strictDeps, __structuredAttrs, modernize
Date: Mon, 30 Nov 2026 06:42:35 +0000
Message-ID: <595414.patch.607ff9900983@nixpkgs.nixlore.dev>
In-Reply-To: <595414@nixpkgs.nixlore.dev>
References: <595414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595414/commits/607ff9900983a0c48e592d267e99e1c8e1730084
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/le/level-zero/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/le/level-zero/package.nix b/pkgs/by-name/le/level-zero/package.nix
index ca167e4967bc..67258d8f7833 100644
--- a/pkgs/by-name/le/level-zero/package.nix
+++ b/pkgs/by-name/le/level-zero/package.nix
@@ -7,6 +7,7 @@
   openvino,
   stdenv,
   nix-update-script,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -36,9 +37,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   setupHook = ./setup-hook.sh;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   passthru = {
     tests = {
       inherit intel-compute-runtime openvino;
+      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
     };
     updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
   };
@@ -48,6 +53,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/oneapi-src/level-zero";
     changelog = "https://github.com/oneapi-src/level-zero/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
+    pkgConfigModules = [
+      "level-zero"
+      "libze_loader"
+    ];
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       ziguana
