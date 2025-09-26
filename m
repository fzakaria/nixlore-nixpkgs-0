From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snagboot: 2.2 -> 2.4
Date: Fri, 26 Sep 2025 06:25:09 +0000
Message-ID: <446249.patch.1914f2f2e9c2@nixpkgs.nixlore.dev>
In-Reply-To: <446249@nixpkgs.nixlore.dev>
References: <446249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446249/commits/1914f2f2e9c2cb6b52ae20ce2176b9fd064ac07c
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snagboot/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sn/snagboot/package.nix b/pkgs/by-name/sn/snagboot/package.nix
index d13ad71332a8..58bff0f669e3 100644
--- a/pkgs/by-name/sn/snagboot/package.nix
+++ b/pkgs/by-name/sn/snagboot/package.nix
@@ -11,14 +11,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "snagboot";
-  version = "2.2";
+  version = "2.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bootlin";
     repo = "snagboot";
     tag = "v${version}";
-    hash = "sha256-JXhh+Ed/ZwytNrMwvGw7jaDBvwDQiUKe+gBDezOCHO4=";
+    hash = "sha256-ZjN4k5prOoEdAT4z37XiHdnUgLsz3zeR3+0zxY+2420=";
   };
 
   build-system = with python3Packages; [
@@ -42,8 +42,11 @@ python3Packages.buildPythonApplication rec {
     libfdt
     # swig
     packaging
+    xmodem
   ];
 
+  pythonRelaxDeps = [ "pylibfdt" ];
+
   optional-dependencies = with python3Packages; {
     gui = [ kivy ];
   };
