From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/68] cavasik: refactor
Date: Fri, 06 Feb 2026 21:29:44 +0000
Message-ID: <487760.patch.4d29d3a1837c@nixpkgs.nixlore.dev>
In-Reply-To: <487760@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760/commits/4d29d3a1837ce8bd5147481e7bfa1f0bb93e71ec
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/ca/cavasik/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ca/cavasik/package.nix b/pkgs/by-name/ca/cavasik/package.nix
index 6b28bd7753bb..6e55cee0ad52 100644
--- a/pkgs/by-name/ca/cavasik/package.nix
+++ b/pkgs/by-name/ca/cavasik/package.nix
@@ -15,19 +15,16 @@
   wrapGAppsHook4,
 }:
 
-let
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "cavasik";
   version = "3.2.0";
-in
-python3Packages.buildPythonApplication {
-  inherit pname version;
 
   pyproject = false; # Built with meson
 
   src = fetchFromGitHub {
     owner = "TheWisker";
     repo = "Cavasik";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-O8rFtqzmDktXKF3219RAo1yxqjfPm1qkHhAyoT7N8AU=";
   };
 
@@ -80,4 +77,4 @@ python3Packages.buildPythonApplication {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ starryreverie ];
   };
-}
+})
