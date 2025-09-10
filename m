From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-plugins: 15.0.0 -> 16.0.0
Date: Wed, 10 Sep 2025 16:08:29 +0000
Message-ID: <441809.patch.da852dcb8c92@nixpkgs.nixlore.dev>
In-Reply-To: <441809@nixpkgs.nixlore.dev>
References: <441809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441809/commits/da852dcb8c929054803f74b2b632706c6130db57
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-plugins/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ni/nix-plugins/package.nix b/pkgs/by-name/ni/nix-plugins/package.nix
index e9fb5d62d1f5..9a1215c4185f 100644
--- a/pkgs/by-name/ni/nix-plugins/package.nix
+++ b/pkgs/by-name/ni/nix-plugins/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   nixVersions,
   nixComponents ? nixVersions.nixComponents_2_30,
   cmake,
@@ -12,24 +11,15 @@
 
 stdenv.mkDerivation rec {
   pname = "nix-plugins";
-  version = "15.0.0";
+  version = "16.0.0";
 
   src = fetchFromGitHub {
     owner = "shlevy";
     repo = "nix-plugins";
     rev = version;
-    hash = "sha256-C4VqKHi6nVAHuXVhqvTRRyn0Bb619ez4LzgUWPH1cbM=";
+    hash = "sha256-yofHs1IyAkyMqrWlLkmnX+CmH+qsvlhKN1YZM4nRf1M=";
   };
 
-  patches = [
-    # https://github.com/shlevy/nix-plugins/pull/22
-    (fetchpatch2 {
-      name = "fix-build-nix-2.28.patch";
-      url = "https://github.com/shlevy/nix-plugins/commit/7279e18911fede252b95765d3920dd38b206271a.patch";
-      hash = "sha256-Mwjxg7IUVrBefGz1iRJBGqkVCDqG1v8qT4StrINkXH8=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     pkg-config
