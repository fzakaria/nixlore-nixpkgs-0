From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] owocr: enable __structuredAttrs, add meta attributes
Date: Tue, 04 Aug 2026 09:36:35 +0000
Message-ID: <549079.patch.23693bb89fb5@nixpkgs.nixlore.dev>
In-Reply-To: <549079@nixpkgs.nixlore.dev>
References: <549079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549079/commits/23693bb89fb538d036f524aa6b52694dccfb3ed6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ow/owocr/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ow/owocr/package.nix b/pkgs/by-name/ow/owocr/package.nix
index 999f542a8a82..fed2260b6573 100644
--- a/pkgs/by-name/ow/owocr/package.nix
+++ b/pkgs/by-name/ow/owocr/package.nix
@@ -7,6 +7,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pname = "owocr";
   version = "1.26.8";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "AuroraWright";
@@ -62,7 +63,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
   meta = {
     description = "Optical character recognition for Japanese text";
     homepage = "https://github.com/AuroraWright/owocr";
+    changelog = "https://github.com/AuroraWright/owocr/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ sigmanificient ];
+    mainProgram = "owocr";
   };
 })
