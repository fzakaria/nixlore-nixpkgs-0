From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] advent-of-code-data: use finalAttrs
Date: Sat, 10 Oct 2026 13:51:03 +0000
Message-ID: <572496.patch.6c2d4f6229de@nixpkgs.nixlore.dev>
In-Reply-To: <572496@nixpkgs.nixlore.dev>
References: <572496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572496/commits/6c2d4f6229dee30e8f21093a3dd878540d1b58a0
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/advent-of-code-data/default.nix        | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/advent-of-code-data/default.nix b/pkgs/development/python-modules/advent-of-code-data/default.nix
index ae25e39beaa7..2d65bc488d2b 100644
--- a/pkgs/development/python-modules/advent-of-code-data/default.nix
+++ b/pkgs/development/python-modules/advent-of-code-data/default.nix
@@ -23,7 +23,7 @@
   tzlocal,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "advent-of-code-data";
   version = "2.2.0";
   pyproject = true;
@@ -31,7 +31,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "wimglenn";
     repo = "advent-of-code-data";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Oe+9Ur5O2GSRY7qB8oja7quJqEX/0yXKh4R5+N4kv7Q=";
   };
 
@@ -74,9 +74,9 @@ buildPythonPackage rec {
   meta = {
     description = "Get your Advent of Code data with a single import statement";
     homepage = "https://github.com/wimglenn/advent-of-code-data";
-    changelog = "https://github.com/wimglenn/advent-of-code-data/releases/tag/${src.tag}";
+    changelog = "https://github.com/wimglenn/advent-of-code-data/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ aadibajpai ];
     platforms = lib.platforms.unix;
   };
-}
+})
