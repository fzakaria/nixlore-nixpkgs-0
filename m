From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_easycrypt:_2025.11_=E2=86=92_2026.02?=
Date: Wed, 11 Feb 2026 05:05:53 +0000
Message-ID: <489320.patch.e73a8479843e@nixpkgs.nixlore.dev>
In-Reply-To: <489320@nixpkgs.nixlore.dev>
References: <489320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489320/commits/e73a8479843e9b74821dcc9f3579544fcff9a708
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c2eb46556c500d9daeaff367695211d836965a21)
---
 .../science/logic/easycrypt/default.nix             | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/science/logic/easycrypt/default.nix b/pkgs/applications/science/logic/easycrypt/default.nix
index bbc37bb7dcd5..af361c0eef50 100644
--- a/pkgs/applications/science/logic/easycrypt/default.nix
+++ b/pkgs/applications/science/logic/easycrypt/default.nix
@@ -9,15 +9,15 @@
   python3,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "easycrypt";
-  version = "2025.11";
+  version = "2026.02";
 
   src = fetchFromGitHub {
     owner = "easycrypt";
     repo = "easycrypt";
-    tag = "r${version}";
-    hash = "sha256-BLyC8AB075Nyhb5heIKVkxnWWt4Zn8Doo10ShsACJ4g=";
+    tag = "r${finalAttrs.version}";
+    hash = "sha256-ii/msqNUPZ7jQXG2fEkEpsGXc4sw6DcyaTIw21lrl7M=";
   };
 
   nativeBuildInputs =
@@ -35,6 +35,7 @@ stdenv.mkDerivation rec {
     batteries
     dune-build-info
     dune-site
+    markdown
     pcre2
     why3
     yojson
@@ -46,7 +47,7 @@ stdenv.mkDerivation rec {
   strictDeps = true;
 
   postPatch = ''
-    substituteInPlace dune-project --replace-fail '(name easycrypt)' '(name easycrypt)(version ${version})'
+    substituteInPlace dune-project --replace-fail '(name easycrypt)' '(name easycrypt)(version ${finalAttrs.version})'
   '';
 
   pythonPath = with python3.pkgs; [ pyyaml ];
@@ -67,4 +68,4 @@ stdenv.mkDerivation rec {
     description = "Computer-Aided Cryptographic Proofs";
     mainProgram = "easycrypt";
   };
-}
+})
