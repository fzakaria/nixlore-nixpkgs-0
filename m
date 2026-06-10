From: =?utf-8?q?Tom=C3=A1s_Rivera?= <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pius: migrate to pyproject; use finalAttrs, tag and hash
Date: Wed, 10 Jun 2026 13:28:05 +0000
Message-ID: <530361.patch.c272e8c1e5a9@nixpkgs.nixlore.dev>
In-Reply-To: <530361@nixpkgs.nixlore.dev>
References: <530361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530361/commits/c272e8c1e5a98e09ad4c07fc52deebe9721bdb6a
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pius/package.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/pi/pius/package.nix b/pkgs/by-name/pi/pius/package.nix
index a6384b2d70a8..0b54ebb72fcc 100644
--- a/pkgs/by-name/pi/pius/package.nix
+++ b/pkgs/by-name/pi/pius/package.nix
@@ -6,20 +6,19 @@
   perl,
 }:
 
-let
-  version = "3.0.0";
-in
-python3Packages.buildPythonApplication {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "pius";
   namePrefix = "";
-  inherit version;
-  format = "setuptools";
+  version = "3.0.0";
+  pyproject = true;
+
+  build-system = with python3Packages; [ setuptools ];
 
   src = fetchFromGitHub {
     owner = "jaymzh";
     repo = "pius";
-    rev = "v${version}";
-    sha256 = "0l87dx7n6iwy8alxnhvval8h1kl4da6a59hsilbi65c6bpj4dh3y";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-fsBG5F2GFRMXjRqmooxqhM4AEVV7Q9upQp5HY09vB1E=";
   };
 
   patchPhase = ''
@@ -47,4 +46,4 @@ python3Packages.buildPythonApplication {
     platforms = lib.platforms.gnu ++ lib.platforms.linux;
     maintainers = [ ];
   };
-}
+})
