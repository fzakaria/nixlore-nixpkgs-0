From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] monophony: 4.1.2 -> 4.2.0
Date: Mon, 08 Dec 2025 05:59:13 +0000
Message-ID: <468884.patch.ff96a0e0df3f@nixpkgs.nixlore.dev>
In-Reply-To: <468884@nixpkgs.nixlore.dev>
References: <468884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468884/commits/ff96a0e0df3fe905bb0ca9e2f1dbb93a8907f96b
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/monophony/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/monophony/package.nix b/pkgs/by-name/mo/monophony/package.nix
index 7d88cc28f90b..f846dc629bc9 100644
--- a/pkgs/by-name/mo/monophony/package.nix
+++ b/pkgs/by-name/mo/monophony/package.nix
@@ -12,14 +12,14 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "monophony";
-  version = "4.1.2";
+  version = "4.2.0";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "zehkira";
     repo = "monophony";
     tag = "v${version}";
-    hash = "sha256-nX4GXuQd+WzaRGBtsWduUpwtA3DGjpRkcxPmoEj7FIA=";
+    hash = "sha256-SrRWMbI+seA7LlOU6dxlbhRKM8Ufa3KLo1tjeCtBWEY=";
   };
 
   sourceRoot = "${src.name}/source";
@@ -28,6 +28,7 @@ python3Packages.buildPythonApplication rec {
     mprisify
     requests
     ytmusicapi
+    logboth
   ];
 
   build-system = with python3Packages; [
@@ -51,7 +52,9 @@ python3Packages.buildPythonApplication rec {
     gstreamer
   ]);
 
-  postInstall = "make install prefix=$out";
+  postInstall = ''
+    make install prefix=$out
+  '';
 
   dontWrapGApps = true;
 
