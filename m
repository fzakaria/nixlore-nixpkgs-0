From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/68] plakativ: refactor
Date: Fri, 06 Feb 2026 21:30:16 +0000
Message-ID: <487760.patch.d8583a10c85a@nixpkgs.nixlore.dev>
In-Reply-To: <487760@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760/commits/d8583a10c85a761419944ed52160f79bda7d4f7a
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/pl/plakativ/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pl/plakativ/package.nix b/pkgs/by-name/pl/plakativ/package.nix
index d7b14371f5fe..8c93bda568e0 100644
--- a/pkgs/by-name/pl/plakativ/package.nix
+++ b/pkgs/by-name/pl/plakativ/package.nix
@@ -4,16 +4,14 @@
   fetchPypi,
   guiSupport ? true,
 }:
-let
+
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "plakativ";
   version = "0.5.3";
-in
-python3Packages.buildPythonApplication {
   pyproject = true;
-  inherit pname version;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-6TvMznd5obkn/gsQTyZ6Pc/dF55I53987EbuSNAlY58=";
   };
 
@@ -36,4 +34,4 @@ python3Packages.buildPythonApplication {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ marcin-serwin ];
   };
-}
+})
