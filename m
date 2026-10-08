From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] fastflix: remove redundant __structuredAttrs, use finalAttrs
Date: Thu, 08 Oct 2026 20:47:04 +0000
Message-ID: <571869.patch.5f9a4ef3ca85@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/5f9a4ef3ca85311a66a3a80bfa2b239b55646fd3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastflix/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/fa/fastflix/package.nix b/pkgs/by-name/fa/fastflix/package.nix
index ed1d4964603d..13ea19c50c3c 100644
--- a/pkgs/by-name/fa/fastflix/package.nix
+++ b/pkgs/by-name/fa/fastflix/package.nix
@@ -8,17 +8,15 @@
   tesseract,
 }:
 
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "fastflix";
   version = "6.2.1";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   src = fetchFromGitHub {
     owner = "cdgriffith";
     repo = "FastFlix";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-vlMS3Grqp6Ys1++711lwRuFC4LhcyrHtU/S3MGB4riY=";
   };
 
@@ -115,10 +113,10 @@ python3Packages.buildPythonApplication rec {
   meta = {
     description = "Simple and friendly GUI for encoding videos";
     homepage = "https://github.com/cdgriffith/FastFlix";
-    changelog = "https://github.com/cdgriffith/FastFlix/releases/tag/${version}";
+    changelog = "https://github.com/cdgriffith/FastFlix/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ sophronesis ];
     platforms = lib.platforms.linux;
     mainProgram = "fastflix";
   };
-}
+})
