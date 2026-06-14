From: "Nova DasSarma" <nova@noblejury.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.pynput: unbreak on darwin
Date: Sun, 14 Jun 2026 07:53:51 +0000
Message-ID: <531586.patch.595103c57c4d@nixpkgs.nixlore.dev>
In-Reply-To: <531586@nixpkgs.nixlore.dev>
References: <531586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531586/commits/595103c57c4d13554ae0a60c3ec22021822dcaf2
X-GitHub-Login: l1n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The macOS backend imports HIServices (ApplicationServices) and uses Quartz,
but no pyobjc dependencies were added on darwin, so importing pynput failed
at runtime - hence the broken flag. Add the two frameworks pynput's darwin
backend needs and drop the broken marker.

Tested on aarch64-darwin: `from pynput import keyboard` and
`HIServices.AXIsProcessTrusted()` both succeed.

Assisted-by: Claude Code (model: Claude Opus 4.8)
---
 pkgs/development/python-modules/pynput/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pynput/default.nix b/pkgs/development/python-modules/pynput/default.nix
index 22671fe18f2e..d27999d63045 100644
--- a/pkgs/development/python-modules/pynput/default.nix
+++ b/pkgs/development/python-modules/pynput/default.nix
@@ -14,6 +14,8 @@
   xlib,
   evdev,
   six,
+  pyobjc-framework-ApplicationServices,
+  pyobjc-framework-Quartz,
 
   # tests
   unittestCheckHook,
@@ -52,6 +54,11 @@ buildPythonPackage rec {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     evdev
     xlib
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # the darwin backend imports HIServices (ApplicationServices) and Quartz
+    pyobjc-framework-ApplicationServices
+    pyobjc-framework-Quartz
   ];
 
   doCheck = false; # requires running X server
@@ -59,7 +66,6 @@ buildPythonPackage rec {
   nativeCheckInputs = [ unittestCheckHook ];
 
   meta = {
-    broken = stdenv.hostPlatform.isDarwin;
     description = "Library to control and monitor input devices";
     homepage = "https://github.com/moses-palmer/pynput";
     license = lib.licenses.lgpl3;
