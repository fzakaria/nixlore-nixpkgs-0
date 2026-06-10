From: =?utf-8?q?Tom=C3=A1s_Rivera?= <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixbang: migrate to pyproject; use tag and hash
Date: Wed, 10 Jun 2026 13:40:47 +0000
Message-ID: <530369.patch.d14b29c55a30@nixpkgs.nixlore.dev>
In-Reply-To: <530369@nixpkgs.nixlore.dev>
References: <530369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530369/commits/d14b29c55a30fafe822f470857e69c2e91bc3700
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixbang/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ni/nixbang/package.nix b/pkgs/by-name/ni/nixbang/package.nix
index c9523899a724..9b6610a34b85 100644
--- a/pkgs/by-name/ni/nixbang/package.nix
+++ b/pkgs/by-name/ni/nixbang/package.nix
@@ -4,19 +4,21 @@
   fetchFromGitHub,
 }:
 
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "nixbang";
   version = "0.1.2";
-  format = "setuptools";
+  pyproject = true;
   namePrefix = "";
 
   src = fetchFromGitHub {
     owner = "madjar";
     repo = "nixbang";
-    rev = version;
-    sha256 = "1kzk53ry60i814wa6n9y2ni0bcxhbi9p8gdv10b974gf23mhi8vc";
+    tag = finalAttrs.version;
+    hash = "sha256-bKMI6xDukZMWCLs9dFNcsLMFohU+WaM4CSgC4/Mo888=";
   };
 
+  build-system = with python3Packages; [ setuptools ];
+
   meta = {
     homepage = "https://github.com/madjar/nixbang";
     description = "Special shebang to run scripts in a nix-shell";
@@ -24,4 +26,4 @@ python3Packages.buildPythonApplication rec {
     maintainers = [ lib.maintainers.madjar ];
     platforms = lib.platforms.all;
   };
-}
+})
