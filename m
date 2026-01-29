From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libqb: 2.0.8 -> 2.0.9
Date: Thu, 29 Jan 2026 12:05:54 +0000
Message-ID: <485029.patch.7c930813abe9@nixpkgs.nixlore.dev>
In-Reply-To: <485029@nixpkgs.nixlore.dev>
References: <485029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485029/commits/7c930813abe957275ca170bba760597f76fea62f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4df70cecb72829fd27d698d675a9c704b501a55a)
---
 pkgs/by-name/li/libqb/package.nix | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/li/libqb/package.nix b/pkgs/by-name/li/libqb/package.nix
index 0badad4cc9eb..6c7a329210f2 100644
--- a/pkgs/by-name/li/libqb/package.nix
+++ b/pkgs/by-name/li/libqb/package.nix
@@ -10,23 +10,15 @@
 
 stdenv.mkDerivation rec {
   pname = "libqb";
-  version = "2.0.8";
+  version = "2.0.9";
 
   src = fetchFromGitHub {
     owner = "ClusterLabs";
     repo = "libqb";
-    rev = "v${version}";
-    sha256 = "sha256-ZjxC7W4U8T68mZy/OvWj/e4W9pJIj2lVDoEjxXYr/G8=";
+    tag = "v${version}";
+    hash = "sha256-e3lXieKy3JqvuAIzXQjq6kDMfMmokXR/v3p4VQDIuOI=";
   };
 
-  patches = [
-    # add a declaration of fdatasync, missing on darwin https://github.com/ClusterLabs/libqb/pull/496
-    (fetchpatch {
-      url = "https://github.com/ClusterLabs/libqb/commit/255ccb70ee19cc0c82dd13e4fd5838ca5427795f.patch";
-      hash = "sha256-6x4B3FM0XSRIeAly8JtMOGOdyunTcbaDzUeBZInXR4U=";
-    })
-  ];
-
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
@@ -35,7 +27,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ libxml2 ];
 
   postPatch = ''
-    sed -i '/# --enable-new-dtags:/,/--enable-new-dtags is required/ d' configure.ac
+    sed -i '/# --enable-new-dtags:/,/esac/ d' configure.ac
   '';
 
   meta = {
