From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/69] python3Packages.pycdio: use finalAttrs
Date: Sun, 04 Jan 2026 23:18:23 +0000
Message-ID: <476981.patch.94f78ac27f08@nixpkgs.nixlore.dev>
In-Reply-To: <476981@nixpkgs.nixlore.dev>
References: <476981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476981/commits/94f78ac27f08ee97d8ab872a23f0b6c28df493e6
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycdio/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pycdio/default.nix b/pkgs/development/python-modules/pycdio/default.nix
index fe191d948abd..3217824701b8 100644
--- a/pkgs/development/python-modules/pycdio/default.nix
+++ b/pkgs/development/python-modules/pycdio/default.nix
@@ -11,7 +11,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pycdio";
   version = "2.1.1-unstable-2024-02-26";
   pyproject = true;
@@ -49,9 +49,9 @@ buildPythonPackage rec {
 
   meta = {
     homepage = "https://www.gnu.org/software/libcdio/";
-    changelog = "https://github.com/rocky/pycdio/blob/${src.rev}/ChangeLog";
+    changelog = "https://github.com/rocky/pycdio/blob/${finalAttrs.src.rev}/ChangeLog";
     description = "Wrapper around libcdio (CD Input and Control library)";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ sigmanificient ];
   };
-}
+})
