From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.static3: modernize
Date: Mon, 07 Sep 2026 11:45:21 +0000
Message-ID: <560853.patch.ab24880e06d9@nixpkgs.nixlore.dev>
In-Reply-To: <560853@nixpkgs.nixlore.dev>
References: <560853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560853/commits/ab24880e06d9982066544c111b01ca452e9d3a4d
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/static3/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/static3/default.nix b/pkgs/development/python-modules/static3/default.nix
index 4269afae1f79..1528afbd3930 100644
--- a/pkgs/development/python-modules/static3/default.nix
+++ b/pkgs/development/python-modules/static3/default.nix
@@ -13,15 +13,17 @@
   webtest,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "static3";
   version = "0.7.0";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "rmohr";
     repo = "static3";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-uFgv+57/UZs4KoOdkFxbvTEDQrJbb0iYJ5JoWWN4yFY=";
   };
 
@@ -41,14 +43,14 @@ buildPythonPackage rec {
     pytest-cov-stub
     webtest
   ]
-  ++ lib.concatAttrValues optional-dependencies;
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   meta = {
-    changelog = "https://github.com/rmohr/static3/releases/tag/v${version}";
+    changelog = "https://github.com/rmohr/static3/releases/tag/${finalAttrs.src.tag}";
     description = "Really simple WSGI way to serve static (or mixed) content";
     mainProgram = "static";
     homepage = "https://github.com/rmohr/static3";
     license = lib.licenses.lgpl21Only;
     maintainers = with lib.maintainers; [ hexa ];
   };
-}
+})
