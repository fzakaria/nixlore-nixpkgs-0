From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pyopen-wakeword: mark broken on darwin
Date: Sat, 08 Nov 2025 11:03:05 +0000
Message-ID: <459712.patch.fa5ab239989f@nixpkgs.nixlore.dev>
In-Reply-To: <459712@nixpkgs.nixlore.dev>
References: <459712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459712/commits/fa5ab239989ff614b526e62761e7edcd79a2b413
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails automatic application of patchelf. Waiting for a source-built libtflite.
---
 pkgs/development/python-modules/pyopen-wakeword/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pyopen-wakeword/default.nix b/pkgs/development/python-modules/pyopen-wakeword/default.nix
index 79114e2b493a..2f5255d364c5 100644
--- a/pkgs/development/python-modules/pyopen-wakeword/default.nix
+++ b/pkgs/development/python-modules/pyopen-wakeword/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   autoPatchelfHook,
   buildPythonPackage,
   fetchFromGitHub,
@@ -45,6 +46,8 @@ buildPythonPackage rec {
   ];
 
   meta = {
+    # elftools.common.exceptions.ELFError: Magic number does not match
+    broken = stdenv.hostPlatform.isDarwin;
     description = "Alternative Python library for openWakeWord";
     homepage = "https://github.com/rhasspy/pyopen-wakeword";
     changelog = "https://github.com/rhasspy/pyopen-wakeword/blob/${src.tag}/CHANGELOG.md";
