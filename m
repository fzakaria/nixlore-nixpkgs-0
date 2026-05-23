From: "FlashOnFire_" <flashonfire.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mypy: fix cross compilation
Date: Sat, 23 May 2026 13:21:58 +0000
Message-ID: <523354.patch.11aa871c2290@nixpkgs.nixlore.dev>
In-Reply-To: <523354@nixpkgs.nixlore.dev>
References: <523354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523354/commits/11aa871c2290aa6407227e255da0820a575d2109
X-GitHub-Login: flashonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
