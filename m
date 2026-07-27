From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pygame-gui: fix METADATA version
Date: Mon, 27 Jul 2026 12:05:49 +0000
Message-ID: <546275.patch.36bc4bd99036@nixpkgs.nixlore.dev>
In-Reply-To: <546275@nixpkgs.nixlore.dev>
References: <546275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546275/commits/36bc4bd99036a53618de43ce709dce54e1aa35ab
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the new updateScript
---
 .../python-modules/pygame-gui/default.nix     | 21 ++++++++++---------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/pygame-gui/default.nix b/pkgs/development/python-modules/pygame-gui/default.nix
index a47361b3d9b4..b0b15fcd83e6 100644
--- a/pkgs/development/python-modules/pygame-gui/default.nix
+++ b/pkgs/development/python-modules/pygame-gui/default.nix
@@ -17,20 +17,19 @@
   writableTmpDirAsHomeHook,
 
   # passthru
-  nix-update-script,
+  writeScript,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pygame-gui";
-  version = "0614";
+  version = "0.6.14";
   pyproject = true;
   __structuredAttrs = true;
-  # nixpkgs-update: no auto update
 
   src = fetchFromGitHub {
     owner = "MyreMylar";
     repo = "pygame_gui";
-    tag = "v_${finalAttrs.version}";
+    tag = "v_${lib.replaceString "." "" finalAttrs.version}";
     hash = "sha256-wLvWaJuXMXk7zOaSZfIpsXhQt+eCjOtlh8IRuKbR75o=";
   };
 
@@ -93,12 +92,14 @@ buildPythonPackage (finalAttrs: {
 
   disabledTestPaths = [ "tests/test_performance/test_text_performance.py" ];
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--version-regex"
-      "v_(.*)"
-    ];
-  };
+  passthru.updateScript = writeScript "update.sh" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell --pure -i bash -p curl cacert jq nix-update git
+    set -xeuo pipefail
+
+    version=$(curl -s https://pypi.org/pypi/pygame-gui/json | jq -r '.info.version')
+    nix-update --version "$version" python3Packages.pygame-gui
+  '';
 
   meta = {
     description = "GUI system for pygame";
