From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] addDriverRunpath: rewrite using makeSetupHook
Date: Sun, 14 Dec 2025 13:21:03 +0000
Message-ID: <470731.patch.2cb85634454c@nixpkgs.nixlore.dev>
In-Reply-To: <470731@nixpkgs.nixlore.dev>
References: <470731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470731/commits/2cb85634454cbbcf7ad155f0d8540d026d7a8432
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/addDriverRunpath/package.nix | 26 ++++++++++----------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ad/addDriverRunpath/package.nix b/pkgs/by-name/ad/addDriverRunpath/package.nix
index 7e31a396b463..29832b303ad6 100644
--- a/pkgs/by-name/ad/addDriverRunpath/package.nix
+++ b/pkgs/by-name/ad/addDriverRunpath/package.nix
@@ -1,14 +1,14 @@
-{ lib, stdenv }:
+{
+  lib,
+  stdenv,
+  makeSetupHook,
+}:
+makeSetupHook {
+  name = "add-driver-runpath-hook";
 
-stdenv.mkDerivation {
-  name = "add-driver-runpath";
-
-  # Named "opengl-driver" for legacy reasons, but it is the path to
-  # hardware drivers installed by NixOS
-  env.driverLink = "/run/opengl-driver" + lib.optionalString stdenv.hostPlatform.isi686 "-32";
-
-  buildCommand = ''
-    mkdir -p $out/nix-support
-    substituteAll ${./setup-hook.sh} $out/nix-support/setup-hook
-  '';
-}
+  substitutions = {
+    # Named "opengl-driver" for legacy reasons, but it is the path to
+    # hardware drivers installed by NixOS
+    driverLink = "/run/opengl-driver" + lib.optionalString stdenv.hostPlatform.isi686 "-32";
+  };
+} ./setup-hook.sh
