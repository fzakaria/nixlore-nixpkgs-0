From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pulsectl: modernize and migrate to pyproject
Date: Fri, 22 May 2026 02:32:14 +0000
Message-ID: <522892.patch.b9e0265f2f8d@nixpkgs.nixlore.dev>
In-Reply-To: <522892@nixpkgs.nixlore.dev>
References: <522892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522892/commits/b9e0265f2f8d201dd56a9fbecf897feaa4ab4b9e
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pulsectl/default.nix         | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pulsectl/default.nix b/pkgs/development/python-modules/pulsectl/default.nix
index b7dabb2abaa0..e072c2b302ff 100644
--- a/pkgs/development/python-modules/pulsectl/default.nix
+++ b/pkgs/development/python-modules/pulsectl/default.nix
@@ -8,15 +8,17 @@
   stdenv,
   pulseaudio,
   unittestCheckHook,
+  setuptools,
+  writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pulsectl";
   version = "24.12.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-KI1nFSMqxvPc2xI/vsqiwLmlDqQIfm6Hw/hBqwqKB/w=";
   };
 
@@ -28,21 +30,20 @@ buildPythonPackage rec {
     })
   ];
 
+  build-system = [ setuptools ];
+
   pythonImportsCheck = [ "pulsectl" ];
 
   nativeCheckInputs = [
+    writableTmpDirAsHomeHook
     unittestCheckHook
     pulseaudio
   ];
 
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
-
   meta = {
     description = "Python high-level interface and ctypes-based bindings for PulseAudio (libpulse)";
     homepage = "https://github.com/mk-fg/python-pulse-control";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ hexa ];
   };
-}
+})
