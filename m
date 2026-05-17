From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libmt32emu: Add passthru.updateScript
Date: Sun, 17 May 2026 17:05:44 +0000
Message-ID: <521302.patch.e2ef45840ffe@nixpkgs.nixlore.dev>
In-Reply-To: <521302@nixpkgs.nixlore.dev>
References: <521302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521302/commits/e2ef45840ffeab38ece8cf31b025bd20d24af1d3
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmt32emu/package.nix | 56 ++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)

diff --git a/pkgs/by-name/li/libmt32emu/package.nix b/pkgs/by-name/li/libmt32emu/package.nix
index 9de77adc2e7c..10f5b9ed3a8c 100644
--- a/pkgs/by-name/li/libmt32emu/package.nix
+++ b/pkgs/by-name/li/libmt32emu/package.nix
@@ -2,6 +2,10 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  gitUpdater,
+  nix,
+  writeShellApplication,
+  _experimental-update-script-combinators,
   cmake,
 }:
 
@@ -36,6 +40,58 @@ stdenv.mkDerivation (finalAttrs: {
       --replace "$dev/$dev/" "$dev/"
   '';
 
+  passthru = {
+    # Otherwise x.y.z in version != x_y_z in tag, and bump to same version is attempted
+    unfixVersionScript = writeShellApplication {
+      name = "unfix-libmt32emu-version";
+
+      runtimeInputs = [
+        nix
+      ];
+
+      text = ''
+        export UPDATE_NIX_ATTR_PATH="''${UPDATE_NIX_ATTR_PATH:-libmt32emu}"
+
+        preUpdateScriptVersion="$(nix-instantiate . --eval --strict -A "$UPDATE_NIX_ATTR_PATH.version" | cut -d'"' -f2)"
+        unfixedVersion="''${preUpdateScriptVersion//\./_}"
+
+        pkgFile="$(nix-instantiate --eval -E "with import ./. {}; (builtins.unsafeGetAttrPos \"version\" $UPDATE_NIX_ATTR_PATH).file" | cut -d'"' -f2)"
+
+        sed -i -e "s/version = \"$preUpdateScriptVersion\"/version = \"$unfixedVersion\"/g" "$pkgFile"
+      '';
+    };
+
+    updateTagScript = gitUpdater {
+      rev-prefix = "libmt32emu_";
+    };
+
+    # gitUpdater lacks an option for modifying new tag
+    fixVersionScript = writeShellApplication {
+      name = "fix-libmt32emu-version";
+
+      runtimeInputs = [
+        nix
+      ];
+
+      text = ''
+        export UPDATE_NIX_ATTR_PATH="''${UPDATE_NIX_ATTR_PATH:-libmt32emu}"
+
+        postUpdateScriptVersion="$(nix-instantiate . --eval --strict -A "$UPDATE_NIX_ATTR_PATH.version" | cut -d'"' -f2)"
+        fixedVersion="''${postUpdateScriptVersion//_/.}"
+
+        pkgFile="$(nix-instantiate --eval -E "with import ./. {}; (builtins.unsafeGetAttrPos \"version\" $UPDATE_NIX_ATTR_PATH).file" | cut -d'"' -f2)"
+
+        sed -i -e "s/version = \"$postUpdateScriptVersion\"/version = \"$fixedVersion\"/g" "$pkgFile"
+      '';
+    };
+
+    updateScript = _experimental-update-script-combinators.sequence [
+      (lib.getExe finalAttrs.passthru.unfixVersionScript)
+      (finalAttrs.passthru.updateTagScript.command)
+      (lib.getExe finalAttrs.passthru.fixVersionScript)
+    ];
+  };
+
   meta = {
     homepage = "https://munt.sourceforge.net/";
     description = "Library to emulate Roland MT-32, CM-32L, CM-64 and LAPC-I devices";
