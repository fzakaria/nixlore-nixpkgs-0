From: =?utf-8?q?Tom=C3=A1s_Rivera?= <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] wikicurses: migrate to pyproject
Date: Sun, 14 Jun 2026 00:12:11 +0000
Message-ID: <531500.patch.6e9b489ec5ac@nixpkgs.nixlore.dev>
In-Reply-To: <531500@nixpkgs.nixlore.dev>
References: <531500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531500/commits/6e9b489ec5ac4c2b55f8dbfc8d3dc7b8c68c0382
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wikicurses/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/wikicurses/package.nix b/pkgs/by-name/wi/wikicurses/package.nix
index c68450266dd7..48ac7762a14f 100644
--- a/pkgs/by-name/wi/wikicurses/package.nix
+++ b/pkgs/by-name/wi/wikicurses/package.nix
@@ -7,8 +7,10 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   version = "1.4";
-  format = "setuptools";
   pname = "wikicurses";
+  pyproject = true;
+
+  build-system = with python3Packages; [ setuptools ];
 
   src = fetchFromGitHub {
     owner = "ids1024";
@@ -26,7 +28,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     installShellFiles
   ];
 
-  propagatedBuildInputs = with python3Packages; [
+  dependencies = with python3Packages; [
     urwid
     beautifulsoup4
     lxml
