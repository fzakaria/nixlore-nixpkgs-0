From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] json-glib: add pkgConfigModules and testMetaPkgConfig
Date: Fri, 20 Nov 2026 12:07:45 +0000
Message-ID: <590834.patch.6134533b08d9@nixpkgs.nixlore.dev>
In-Reply-To: <590834@nixpkgs.nixlore.dev>
References: <590834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590834/commits/6134533b08d91679e80058ca609e98509709cffd
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/json-glib/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/js/json-glib/package.nix b/pkgs/by-name/js/json-glib/package.nix
index 4dd8c0fea97d..f16edbd4b11c 100644
--- a/pkgs/by-name/js/json-glib/package.nix
+++ b/pkgs/by-name/js/json-glib/package.nix
@@ -19,6 +19,7 @@
   libxslt,
   fixDarwinDylibNames,
   gnome,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -94,6 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     tests = {
       installedTests = nixosTests.installed-tests.json-glib;
+      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
     };
 
     updateScript = gnome.updateScript {
@@ -110,5 +112,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.lgpl21Plus;
     teams = [ lib.teams.gnome ];
     platforms = with lib.platforms; unix;
+    pkgConfigModules = [ "json-glib-1.0" ];
   };
 })
