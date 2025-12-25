From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pytest-subprocess: fix build by not applying patch
Date: Thu, 25 Dec 2025 09:49:44 +0000
Message-ID: <474045.patch.5a4c6c1b61fd@nixpkgs.nixlore.dev>
In-Reply-To: <474045@nixpkgs.nixlore.dev>
References: <474045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474045/commits/5a4c6c1b61fd12e51822af1f4162889dd08a8a30
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pytest-subprocess/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytest-subprocess/default.nix b/pkgs/development/python-modules/pytest-subprocess/default.nix
index cad1c4effcfd..7110f205387c 100644
--- a/pkgs/development/python-modules/pytest-subprocess/default.nix
+++ b/pkgs/development/python-modules/pytest-subprocess/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   pythonOlder,
   fetchFromGitHub,
+  pythonAtLeast,
   fetchpatch,
   setuptools,
   pytest,
@@ -29,9 +30,11 @@ buildPythonPackage rec {
     hash = "sha256-3vBYOk/P78NOjAbs3fT6py5QOOK3fX+AKtO4j5vxZfk=";
   };
 
-  patches = [
+  patches = lib.optionals (pythonAtLeast "3.13") [
     (fetchpatch {
       # python 3.14 compat
+      # the patch however breaks 3.12:
+      # https://github.com/aklajnert/pytest-subprocess/issues/192
       url = "https://github.com/aklajnert/pytest-subprocess/commit/be30d9a94ba45afb600717e3fcd95b8b2ff2c60e.patch";
       hash = "sha256-TYk/Zu2MF+ROEKTgZI1rzA2MlW2it++xElfGZS0Dn5s=";
     })
