From: "Antonio" <vozaanthony@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpff: 20111114 -> 20231205
Date: Tue, 22 Jul 2025 09:10:10 +0000
Message-ID: <427398.patch.7f630f5ce925@nixpkgs.nixlore.dev>
In-Reply-To: <427398@nixpkgs.nixlore.dev>
References: <427398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427398/commits/7f630f5ce925e91ecf39f6f8f440fcd6012315be
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cd6364be9e474997c5aad6e44041e4180ed94d8f)
---
 pkgs/by-name/li/libpff/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/libpff/package.nix b/pkgs/by-name/li/libpff/package.nix
index 31071f5ac9fb..dbc9b5d40f3d 100644
--- a/pkgs/by-name/li/libpff/package.nix
+++ b/pkgs/by-name/li/libpff/package.nix
@@ -6,13 +6,13 @@
   autoreconfHook,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libpff";
-  version = "20211114";
+  version = "20231205";
 
   src = fetchzip {
-    url = "https://github.com/libyal/libpff/releases/download/${version}/libpff-alpha-${version}.tar.gz";
-    sha256 = "sha256-UmGRBgi78nDSuuOXi/WmODojWU5AbQGKNQwLseoh714=";
+    url = "https://github.com/libyal/libpff/releases/download/${finalAttrs.version}/libpff-alpha-${finalAttrs.version}.tar.gz";
+    hash = "sha256-VrdfZRC2iwTfv3YrObQvIH9QZPTi9pUQoAyUcBVJyes=";
   };
 
   nativeBuildInputs = [
@@ -29,8 +29,8 @@ stdenv.mkDerivation rec {
     description = "Library and tools to access the Personal Folder File (PFF) and the Offline Folder File (OFF) format";
     homepage = "https://github.com/libyal/libpff";
     downloadPage = "https://github.com/libyal/libpff/releases";
-    changelog = "https://github.com/libyal/libpff/blob/${version}/ChangeLog";
+    changelog = "https://github.com/libyal/libpff/blob/${finalAttrs.version}/ChangeLog";
     license = lib.licenses.lgpl3Only;
     maintainers = with lib.maintainers; [ hacker1024 ];
   };
-}
+})
