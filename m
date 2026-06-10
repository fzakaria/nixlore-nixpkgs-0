From: "FlashOnFire_" <flashonfire.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mypy: fix cross compilation
Date: Wed, 10 Jun 2026 00:00:29 +0000
Message-ID: <530139.patch.0c7176073c0e@nixpkgs.nixlore.dev>
In-Reply-To: <530139@nixpkgs.nixlore.dev>
References: <530139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530139/commits/0c7176073c0e01a291b1406e41cb5be8438b2484
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 11aa871c2290aa6407227e255da0820a575d2109)
---
 pkgs/development/python-modules/mypy/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mypy/default.nix b/pkgs/development/python-modules/mypy/default.nix
index bbbbb99d5e96..9040eab9ebf8 100644
--- a/pkgs/development/python-modules/mypy/default.nix
+++ b/pkgs/development/python-modules/mypy/default.nix
@@ -13,8 +13,10 @@
   types-psutil,
   types-setuptools,
 
-  # propagates
+  # nativeBuildInputs + propagates
   librt,
+
+  # propagates
   mypy-extensions,
   tomli,
   typing-extensions,
@@ -50,6 +52,10 @@ buildPythonPackage rec {
     rev-prefix = "v";
   };
 
+  nativeBuildInputs = [
+    librt
+  ];
+
   build-system = [
     mypy-extensions
     pathspec
