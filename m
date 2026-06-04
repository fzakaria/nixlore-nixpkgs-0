From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gif-for-cli: migrate to pyproject
Date: Thu, 04 Jun 2026 22:01:24 +0000
Message-ID: <528148.patch.c5e10a38d1c3@nixpkgs.nixlore.dev>
In-Reply-To: <528148@nixpkgs.nixlore.dev>
References: <528148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528148/commits/c5e10a38d1c3679585c16e2db71cd870962c27f4
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gif-for-cli/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gif-for-cli/package.nix b/pkgs/by-name/gi/gif-for-cli/package.nix
index 8afdc6765c1d..016e466a8888 100644
--- a/pkgs/by-name/gi/gif-for-cli/package.nix
+++ b/pkgs/by-name/gi/gif-for-cli/package.nix
@@ -11,7 +11,7 @@
 python3Packages.buildPythonApplication {
   pname = "gif-for-cli";
   version = "1.1.2";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "google";
@@ -30,16 +30,22 @@ python3Packages.buildPythonApplication {
   ];
 
   # coverage is not needed to build and test this package
+  # The symlinking of third_party in setup.py doesn't work correctly with pyproject = true, so we copy instead
   postPatch = ''
     sed -i '/coverage>=/d' setup.py
+    cp -r third_party gif_for_cli
   '';
 
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
   buildInputs = [
     zlib
     libjpeg
   ];
 
-  propagatedBuildInputs = with python3Packages; [
+  dependencies = with python3Packages; [
     ffmpeg
     pillow
     requests
