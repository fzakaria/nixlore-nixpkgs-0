From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/48] python3Packages.bleak: 2.0.0 -> 2.1.1
Date: Wed, 04 Feb 2026 06:19:22 +0000
Message-ID: <486830.patch.e01ec610c718@nixpkgs.nixlore.dev>
In-Reply-To: <486830@nixpkgs.nixlore.dev>
References: <486830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486830/commits/e01ec610c7180aab25a3e3fdfb0c2a8443f8bde5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hbldh/bleak/compare/v2.0.0...v2.1.1

Changelog: https://github.com/hbldh/bleak/blob/v2.1.1/CHANGELOG.rst
---
 .../python-modules/bleak/default.nix          | 23 +++++++++++--------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/bleak/default.nix b/pkgs/development/python-modules/bleak/default.nix
index f37665386920..ca5d23fe6221 100644
--- a/pkgs/development/python-modules/bleak/default.nix
+++ b/pkgs/development/python-modules/bleak/default.nix
@@ -25,24 +25,27 @@
 
 buildPythonPackage rec {
   pname = "bleak";
-  version = "2.0.0";
+  version = "2.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hbldh";
     repo = "bleak";
     tag = "v${version}";
-    hash = "sha256-UrKJoEyLa75HMCOgxmOqJi1z+32buMra+dwVe5qbBds=";
+    hash = "sha256-zplCwm0LxDTbNvjWK6VYEFe0Azd2ginkoPZpV7Tpv20=";
   };
 
-  postPatch =
-    # bleak checks BlueZ's version with a call to `bluetoothctl --version`
-    lib.optionalString stdenv.hostPlatform.isLinux ''
-      substituteInPlace bleak/backends/bluezdbus/version.py \
-        --replace-fail \
-          '"bluetoothctl"' \
-          '"${lib.getExe' bluez "bluetoothctl"}"'
-    '';
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "ignore:Couldn't import C tracer:coverage.exceptions.CoverageWarning" ""
+  ''
+  # bleak checks BlueZ's version with a call to `bluetoothctl --version`
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    substituteInPlace bleak/backends/bluezdbus/version.py \
+      --replace-fail \
+        '"bluetoothctl"' \
+        '"${lib.getExe' bluez "bluetoothctl"}"'
+  '';
 
   build-system = [ poetry-core ];
 
