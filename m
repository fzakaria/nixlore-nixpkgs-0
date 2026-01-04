From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/69] python3Packages.pbar: use finalAttrs
Date: Sun, 04 Jan 2026 23:18:21 +0000
Message-ID: <476981.patch.4d8b4627ae11@nixpkgs.nixlore.dev>
In-Reply-To: <476981@nixpkgs.nixlore.dev>
References: <476981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476981/commits/4d8b4627ae117787460e686cfdcbdae662c250aa
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pbar/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pbar/default.nix b/pkgs/development/python-modules/pbar/default.nix
index c4dc1393e63f..4cb1afe1c369 100644
--- a/pkgs/development/python-modules/pbar/default.nix
+++ b/pkgs/development/python-modules/pbar/default.nix
@@ -5,7 +5,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pbar";
   version = "2.2.1";
   pyproject = true;
@@ -13,7 +13,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "darvil82";
     repo = "PBar";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-FsEjfusk8isOD52xkjndGQdVC8Vc7N3spLLWQTi3Svc=";
   };
 
@@ -26,4 +26,4 @@ buildPythonPackage rec {
     homepage = "https://darvil82.github.io/PBar";
     maintainers = with lib.maintainers; [ sigmanificient ];
   };
-}
+})
