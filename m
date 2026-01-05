From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/26] python3Packages.pyimgbox: use finalAttrs
Date: Mon, 05 Jan 2026 12:39:11 +0000
Message-ID: <477139.patch.7e6b2215d26d@nixpkgs.nixlore.dev>
In-Reply-To: <477139@nixpkgs.nixlore.dev>
References: <477139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477139/commits/7e6b2215d26da0b17a0fe6a5f1a5fd1da7918947
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyimgbox/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyimgbox/default.nix b/pkgs/development/python-modules/pyimgbox/default.nix
index 284fcc559774..225ed464998d 100644
--- a/pkgs/development/python-modules/pyimgbox/default.nix
+++ b/pkgs/development/python-modules/pyimgbox/default.nix
@@ -11,7 +11,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyimgbox";
   version = "1.0.7";
   pyproject = true;
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     domain = "codeberg.org";
     owner = "plotski";
     repo = "pyimgbox";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-HYKi5nYXJ+5ytQEFVMMm1HxEsD1zMU7cE2mOdwuZxvk=";
   };
 
@@ -48,4 +48,4 @@ buildPythonPackage rec {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ ambroisie ];
   };
-}
+})
