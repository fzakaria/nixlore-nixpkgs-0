From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] csv2md: use finalAttrs
Date: Wed, 20 May 2026 20:09:18 +0000
Message-ID: <522360.patch.ad4fa542e87e@nixpkgs.nixlore.dev>
In-Reply-To: <522360@nixpkgs.nixlore.dev>
References: <522360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522360/commits/ad4fa542e87e75a3ed3025f6c1b9b69653cb3e24
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/csv2md/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/csv2md/default.nix b/pkgs/development/python-modules/csv2md/default.nix
index b255d200771a..04bb04320569 100644
--- a/pkgs/development/python-modules/csv2md/default.nix
+++ b/pkgs/development/python-modules/csv2md/default.nix
@@ -5,7 +5,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "csv2md";
   version = "1.6.0";
   pyproject = true;
@@ -13,7 +13,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "lzakharov";
     repo = "csv2md";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-51MCeM/zfjYMhB8Ryt1RMevEwszAzgYrJsyViEIOYVY=";
   };
 
@@ -24,9 +24,9 @@ buildPythonPackage rec {
   meta = {
     description = "Command line tool for converting CSV files into Markdown tables";
     homepage = "https://github.com/lzakharov/csv2md";
-    changelog = "https://github.com/lzakharov/csv2md/releases/tag/v${version}";
+    changelog = "https://github.com/lzakharov/csv2md/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ t4ccer ];
     mainProgram = "csv2md";
   };
-}
+})
