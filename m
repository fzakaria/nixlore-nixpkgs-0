From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.gst-python: disable tests in Meson when cross-building
Date: Tue, 05 Aug 2025 14:11:14 +0000
Message-ID: <431181.patch.3d846ffde591@nixpkgs.nixlore.dev>
In-Reply-To: <431181@nixpkgs.nixlore.dev>
References: <431181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431181/commits/3d846ffde591078f88c89f7e235802a3909b24bf
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This ensures that tests are disabled when cross-compiling.
---
 pkgs/development/python-modules/gst-python/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/gst-python/default.nix b/pkgs/development/python-modules/gst-python/default.nix
index 9363e91b684c..a137e29e1864 100644
--- a/pkgs/development/python-modules/gst-python/default.nix
+++ b/pkgs/development/python-modules/gst-python/default.nix
@@ -73,6 +73,7 @@ buildPythonPackage rec {
     "-Dpygi-overrides-dir=${placeholder "out"}/${python.sitePackages}/gi/overrides"
     # Exec format error during configure
     "-Dpython-exe=${python.pythonOnBuildForHost.interpreter}"
+    (lib.mesonEnable "tests" (stdenv.buildPlatform.canExecute stdenv.hostPlatform))
   ];
 
   # TODO: Meson setup hook does not like buildPythonPackage
