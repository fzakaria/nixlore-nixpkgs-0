From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.class-doc: mark unsupported
Date: Sat, 24 Oct 2026 15:08:52 +0000
Message-ID: <578350.patch.467f6d69062a@nixpkgs.nixlore.dev>
In-Reply-To: <578350@nixpkgs.nixlore.dev>
References: <578350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578350/commits/467f6d69062a5c65b763c3d0f41c46be61417358
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

project hasn't been updated in 5 years and I would
love to remove it, but as of right now, octoprint
still depends on it.

part of https://github.com/NixOS/nixpkgs/issues/566956

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/development/python-modules/class-doc/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/class-doc/default.nix b/pkgs/development/python-modules/class-doc/default.nix
index b5c5d4b37fe8..5c0a32ba2d7c 100644
--- a/pkgs/development/python-modules/class-doc/default.nix
+++ b/pkgs/development/python-modules/class-doc/default.nix
@@ -6,6 +6,7 @@
   poetry-core,
   more-itertools,
   pytestCheckHook,
+  pythonAtLeast,
 }:
 
 buildPythonPackage {
@@ -19,6 +20,7 @@ buildPythonPackage {
     rev = "9b122d85ce667d096ebee75a49350bbdbd48686d"; # no 0.2.6 version tag
     hash = "sha256-4Sn/TuBvBpl1nvJBg327+sVrjGavkYKEYP32DwLWako=";
   };
+  disabled = pythonAtLeast "3.14";
 
   patches = [
     # https://github.com/danields761/class-doc/pull/2
