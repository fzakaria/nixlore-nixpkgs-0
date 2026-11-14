From: "Hannah Izzie Gesser" <hannah@cyclohexane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vnoise: Add pkg-resources-backport
Date: Sat, 14 Nov 2026 17:30:06 +0000
Message-ID: <588282.patch.2f09ae9fe735@nixpkgs.nixlore.dev>
In-Reply-To: <588282@nixpkgs.nixlore.dev>
References: <588282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588282/commits/2f09ae9fe7359778f12c70d87e67b3c67ac4b869
X-GitHub-Login: 497a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vnoise/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/vnoise/default.nix b/pkgs/development/python-modules/vnoise/default.nix
index e49893c28859..466cba4c6323 100644
--- a/pkgs/development/python-modules/vnoise/default.nix
+++ b/pkgs/development/python-modules/vnoise/default.nix
@@ -5,6 +5,7 @@
   numpy,
   pytestCheckHook,
   setuptools,
+  pkg-resources-backport,
 }:
 
 buildPythonPackage rec {
@@ -19,7 +20,10 @@ buildPythonPackage rec {
     hash = "sha256-nflAh3vj48wneM0wy/+M+XD6GC63KZEIFb1x4SS46YI=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  nativeBuildInputs = [
+    setuptools
+    pkg-resources-backport
+  ];
 
   propagatedBuildInputs = [ numpy ];
 
