From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencv: fix cross compilation for `enablePython = true`
Date: Mon, 20 Oct 2025 23:05:36 +0000
Message-ID: <454018.patch.7429744249eb@nixpkgs.nixlore.dev>
In-Reply-To: <454018@nixpkgs.nixlore.dev>
References: <454018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454018/commits/7429744249eb47955b10a1d07e9fae855c13feaa
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a notable user of `enablePython = true` is `python3Packages.opencv4`.
---
 pkgs/development/libraries/opencv/4.x.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
index 532513e1fe42..6ab1dea79fb9 100644
--- a/pkgs/development/libraries/opencv/4.x.nix
+++ b/pkgs/development/libraries/opencv/4.x.nix
@@ -443,9 +443,11 @@ effectiveStdenv.mkDerivation {
   ]
   ++ optionals enablePython (
     [
-      pythonPackages.pip
-      pythonPackages.wheel
-      pythonPackages.setuptools
+      (pythonPackages.python.pythonOnBuildForHost.withPackages (ps: [
+        ps.pip
+        ps.wheel
+        ps.setuptools
+      ]))
     ]
     ++ optionals (effectiveStdenv.hostPlatform == effectiveStdenv.buildPlatform) [
       pythonPackages.pythonImportsCheckHook
