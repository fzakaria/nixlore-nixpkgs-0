From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] python3Packages.mpv: don't use xorg package set
Date: Mon, 09 Feb 2026 21:55:50 +0000
Message-ID: <488875.patch.564255f230f8@nixpkgs.nixlore.dev>
In-Reply-To: <488875@nixpkgs.nixlore.dev>
References: <488875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488875/commits/564255f230f82e7f7474a88fc3908bffc172f810
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package set has been deprecated in
https://github.com/NixOS/nixpkgs/pull/479724 and its usage is causing
eval failures on staging.

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/development/python-modules/mpv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mpv/default.nix b/pkgs/development/python-modules/mpv/default.nix
index 43662bc0cb67..a4076d57c0cd 100644
--- a/pkgs/development/python-modules/mpv/default.nix
+++ b/pkgs/development/python-modules/mpv/default.nix
@@ -7,7 +7,7 @@
   setuptools,
   pytestCheckHook,
   pyvirtualdisplay,
-  xorg,
+  xvfb,
 }:
 
 buildPythonPackage rec {
@@ -37,7 +37,7 @@ buildPythonPackage rec {
     pyvirtualdisplay
   ]
   ++ lib.optionals stdenv.isLinux [
-    xorg.xvfb
+    xvfb
   ];
 
   pythonImportsCheck = [ "mpv" ];
