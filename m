From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mt32emu-smf2wav: Add passthru.updateScript
Date: Sun, 17 May 2026 17:05:46 +0000
Message-ID: <521302.patch.fb72c5797ac8@nixpkgs.nixlore.dev>
In-Reply-To: <521302@nixpkgs.nixlore.dev>
References: <521302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521302/commits/fb72c5797ac8051281f5a9ad59e070baef539eb2
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mt/mt32emu-smf2wav/package.nix | 56 +++++++++++++++++++++
 1 file changed, 56 insertions(+)

diff --git a/pkgs/by-name/mt/mt32emu-smf2wav/package.nix b/pkgs/by-name/mt/mt32emu-smf2wav/package.nix
index 5fc711ccc164..5ed8a569792c 100644
--- a/pkgs/by-name/mt/mt32emu-smf2wav/package.nix
+++ b/pkgs/by-name/mt/mt32emu-smf2wav/package.nix
@@ -2,6 +2,10 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  gitUpdater,
+  nix,
+  writeShellApplication,
+  _experimental-update-script-combinators,
   cmake,
   glib,
   libmt32emu,
@@ -50,6 +54,58 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "munt_WITH_MT32EMU_SMF2WAV" true)
   ];
 
+  passthru = {
+    # Otherwise x.y.z in version != x_y_z in tag, and bump to same version is attempted
+    unfixVersionScript = writeShellApplication {
+      name = "unfix-mt32emu-smf2wav-version";
+
+      runtimeInputs = [
+        nix
+      ];
+
+      text = ''
+        export UPDATE_NIX_ATTR_PATH="''${UPDATE_NIX_ATTR_PATH:-mt32emu-smf2wav}"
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
+      rev-prefix = "mt32emu_smf2wav_";
+    };
+
+    # gitUpdater lacks an option for modifying new tag
+    fixVersionScript = writeShellApplication {
+      name = "fix-mt32emu-smf2wav-version";
+
+      runtimeInputs = [
+        nix
+      ];
+
+      text = ''
+        export UPDATE_NIX_ATTR_PATH="''${UPDATE_NIX_ATTR_PATH:-mt32emu-smf2wav}"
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
     description = "Produces a WAVE file from a Standard MIDI file (SMF)";
