From: "Gus" <58223632+thegu5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shira: 1.7.1-unstable-2025-08-31 -> 1.8.2
Date: Fri, 06 Mar 2026 06:28:12 +0000
Message-ID: <497114.patch.0b28effa8c26@nixpkgs.nixlore.dev>
In-Reply-To: <497114@nixpkgs.nixlore.dev>
References: <497114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497114/commits/0b28effa8c261d024a22b32eadf0057d955eee8c
X-GitHub-Login: thegu5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shira/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sh/shira/package.nix b/pkgs/by-name/sh/shira/package.nix
index 4fd7651f10de..9d43604560f7 100644
--- a/pkgs/by-name/sh/shira/package.nix
+++ b/pkgs/by-name/sh/shira/package.nix
@@ -5,20 +5,20 @@
   ffmpeg,
 }:
 
-python3Packages.buildPythonApplication {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "shira";
-  version = "1.7.1-unstable-2025-08-31";
+  version = "1.8.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "KraXen72";
     repo = "shira";
-    rev = "a7478efa434597324458441f328c1b2f84c04dbc";
-    hash = "sha256-k15GaOmS0rlQBQldnLo1SzIyCkNQux6P5b7ZG2BIa90=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SgxEvIpjRfc0saoarqw8KySwhbk1UYCGjMcbhhWMhZg=";
   };
 
   build-system = [
-    python3Packages.flit-core
+    python3Packages.hatchling
   ];
 
   dependencies = with python3Packages; [
@@ -46,4 +46,4 @@ python3Packages.buildPythonApplication {
     maintainers = with lib.maintainers; [ thegu5 ];
     mainProgram = "shiradl";
   };
-}
+})
