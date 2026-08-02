From: "autopeasant" <291737287+autopeasant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uhk-agent: fix startup EACCES on smart-macro docs copy
Date: Sun, 02 Aug 2026 22:13:21 +0000
Message-ID: <548597.patch.b3eef9fd2b4b@nixpkgs.nixlore.dev>
In-Reply-To: <548597@nixpkgs.nixlore.dev>
References: <548597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548597/commits/b3eef9fd2b4b3391e3a4b58ad83ba2f79d1937d3
X-GitHub-Login: autopeasant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SmartMacroCopy fs.cp's bundled docs out of the nix store (directory mode
0555) into ~/.config/uhk-agent/smart-macro-docs, preserving source modes.
The nested doc-dev copy then fails with EACCES on mkdir; every subsequent
launch fails with EACCES on unlink of the leftover tree. The unhandled
rejection aborts createWindow, leaving a live process with no window.

Patch the minified SmartMacroCopy to chmod the destination writable
before the first cp (leftover tree) and between the two cps (first
launch), matching UltimateHackingKeyboard/agent#3024. Also wrap the
launcher to chmod the docs tree on every start as defense in depth.

Remove the postFixup once a uhk-agent release containing the upstream
fix is packaged.
---
 pkgs/by-name/uh/uhk-agent/package.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/pkgs/by-name/uh/uhk-agent/package.nix b/pkgs/by-name/uh/uhk-agent/package.nix
index 34955eab32d0..05c84ff04809 100644
--- a/pkgs/by-name/uh/uhk-agent/package.nix
+++ b/pkgs/by-name/uh/uhk-agent/package.nix
@@ -69,6 +69,30 @@ stdenvNoCC.mkDerivation {
     runHook postInstall
   '';
 
+  # SmartMacroCopy fs.cp's bundled docs out of the nix store (dirs mode 0555)
+  # into ~/.config/uhk-agent/smart-macro-docs, preserving source modes. Inside
+  # the minified SmartMacroCopy (Mi) the sequence is:
+  #   1. fs.cp(firmware/doc -> dest)               # creates dest as 0555
+  #   2. fs.cp(firmware/doc-dev -> dest/doc-dev)   # needs write on dest
+  #   3. (later) chmod -R +w smart-macro-docs
+  # Step 2 fails with EACCES on first launch; step 1's force-unlink fails on
+  # every subsequent launch against the leftover 0555 tree. The unhandled
+  # rejection aborts createWindow, leaving a live process with no window.
+  #
+  # Upstream fix: https://github.com/UltimateHackingKeyboard/agent/pull/3024
+  # (Vi is the existing makeFolderWriteableToUserOnLinux helper, hoisted).
+  # Drop this postFixup once a release containing that fix is packaged.
+  postFixup = ''
+    substituteInPlace $out/opt/${pname}/app.asar.unpacked/electron-main.js \
+      --replace-fail \
+        'await(0,Pi.cp)(s,i,{force:!0,recursive:!0});const a=g().join(e.tmpDirectory,"doc-dev"),c=g().join(i,"doc-dev");await(0,Pi.cp)(a,c,{force:!0,recursive:!0}),t.misc("[SmartMacroCopy] done")' \
+        'await Vi(i).catch(()=>{}),await(0,Pi.cp)(s,i,{force:!0,recursive:!0}),await Vi(i);const a=g().join(e.tmpDirectory,"doc-dev"),c=g().join(i,"doc-dev");await(0,Pi.cp)(a,c,{force:!0,recursive:!0}),t.misc("[SmartMacroCopy] done")'
+    wrapProgram $out/bin/${pname} --run '
+      docs="''${XDG_CONFIG_HOME:-$HOME/.config}/uhk-agent/smart-macro-docs"
+      [ -d "$docs" ] && chmod -R u+w "$docs" || true
+    '
+  '';
+
   meta = {
     description = "Configuration application of the Ultimate Hacking Keyboard";
     homepage = "https://github.com/UltimateHackingKeyboard/agent";
