From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] faac: specify and test meta.pkgConfigModules
Date: Fri, 21 Aug 2026 15:19:51 +0000
Message-ID: <555094.patch.a6bfe3be03a7@nixpkgs.nixlore.dev>
In-Reply-To: <555094@nixpkgs.nixlore.dev>
References: <555094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555094/commits/a6bfe3be03a7e6cd9c8dd0151565ad85dae6857c
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faac/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/fa/faac/package.nix b/pkgs/by-name/fa/faac/package.nix
index 3258ad5d56b6..18274582b59f 100644
--- a/pkgs/by-name/fa/faac/package.nix
+++ b/pkgs/by-name/fa/faac/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  testers,
   stdenv,
   fetchFromGitHub,
   meson,
@@ -34,12 +35,19 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     updateScript = nix-update-script { };
+
+    tests.pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+      # tag is "faac-2.1", but specified meson project version is "2.1.0"
+      versionCheck = false;
+    };
   };
 
   meta = {
     changelog = "https://github.com/knik0/faac/releases/tag/${finalAttrs.src.tag}";
     description = "Open source MPEG-4 and MPEG-2 AAC encoder";
     homepage = "https://github.com/knik0/faac";
+    pkgConfigModules = [ "faac" ];
     license = lib.licenses.unfreeRedistributable;
     maintainers = with lib.maintainers; [ tmarkus ];
     platforms = lib.platforms.all;
