From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] lilv: add pkgConfigModules/testMetaPkgConfig
Date: Mon, 09 Nov 2026 16:53:28 +0000
Message-ID: <585575.patch.00d2874560ba@nixpkgs.nixlore.dev>
In-Reply-To: <585575@nixpkgs.nixlore.dev>
References: <585575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585575/commits/00d2874560ba9c5708512063db2e26b10e391069
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lilv/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/lilv/package.nix b/pkgs/by-name/li/lilv/package.nix
index a0a4cf0488b1..597e6f5a8eb2 100644
--- a/pkgs/by-name/li/lilv/package.nix
+++ b/pkgs/by-name/li/lilv/package.nix
@@ -15,6 +15,7 @@
 
   # test derivations
   pipewire,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -82,6 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     tests = {
       inherit pipewire;
+      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
     };
     updateScript = gitUpdater {
       url = "https://gitlab.com/lv2/lilv.git";
@@ -98,5 +100,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = [ ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "lilv-0" ];
   };
 })
