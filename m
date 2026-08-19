From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] censor: 0.10.0 -> 0.10.1
Date: Wed, 19 Aug 2026 13:35:25 +0000
Message-ID: <554308.patch.f2cd2e874071@nixpkgs.nixlore.dev>
In-Reply-To: <554308@nixpkgs.nixlore.dev>
References: <554308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554308/commits/f2cd2e87407167fb2c95cdee718424c2f8fa1ae6
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/censor/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ce/censor/package.nix b/pkgs/by-name/ce/censor/package.nix
index 2333f757ff7a..b4f3b1474b14 100644
--- a/pkgs/by-name/ce/censor/package.nix
+++ b/pkgs/by-name/ce/censor/package.nix
@@ -9,27 +9,33 @@
   ninja,
   pkg-config,
   desktop-file-utils,
+  libxml2,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "censor";
-  version = "0.10.0";
+  version = "0.10.1";
   pyproject = false;
 
   src = fetchFromCodeberg {
     owner = "censor";
     repo = "Censor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-F6ODQyI1hELVpHENmOfEDg0uenniqaICQVPvdDKKLzE=";
+    hash = "sha256-cNUokMWbvwPIq6gdnwkPwMWBlqo3HjqLeSyPyEDYrts=";
   };
 
+  postPatch = ''
+    patchShebangs po/build.sh
+  '';
+
   nativeBuildInputs = [
+    desktop-file-utils
+    gobject-introspection
+    libxml2 # xmllint
     meson
     ninja
     pkg-config
-    gobject-introspection
     wrapGAppsHook4
-    desktop-file-utils
   ];
 
   buildInputs = [
