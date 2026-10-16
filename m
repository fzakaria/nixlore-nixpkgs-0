From: "Tyce Herrman" <Tyce.Herrman@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] whatcable: check installed app and bundled CLI
Date: Fri, 16 Oct 2026 22:32:56 +0000
Message-ID: <575017.patch.2319dd89405d@nixpkgs.nixlore.dev>
In-Reply-To: <575017@nixpkgs.nixlore.dev>
References: <575017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575017/commits/2319dd89405d68daef32659f4e73029293acd46f
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/wh/whatcable/package.nix | 33 ++++++++++++++++++++++++++-
 1 file changed, 32 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wh/whatcable/package.nix b/pkgs/by-name/wh/whatcable/package.nix
index ec74171916b2..a9bf77ee8295 100644
--- a/pkgs/by-name/wh/whatcable/package.nix
+++ b/pkgs/by-name/wh/whatcable/package.nix
@@ -35,13 +35,44 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  nativeInstallCheckInputs = [ versionCheckHook ];
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    re-plistbuddy
+  ];
   versionCheckProgram = writeShellScript "whatcable-version-check" ''
     ${lib.getExe' re-plistbuddy "PlistBuddy"} -c "Print :CFBundleShortVersionString" "$1"
   '';
   versionCheckProgramArg = [ "${placeholder "out"}/Applications/WhatCable.app/Contents/Info.plist" ];
   doInstallCheck = true;
 
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    app="$out/Applications/WhatCable.app"
+    executable=$(PlistBuddy -c 'Print :CFBundleExecutable' "$app/Contents/Info.plist")
+    test -n "$executable"
+    test -x "$app/Contents/MacOS/$executable"
+    test -x "$app/Contents/Helpers/whatcable"
+    test -L "$out/bin/whatcable"
+    test "$(readlink "$out/bin/whatcable")" = "$app/Contents/Helpers/whatcable"
+
+    # Execute a disposable copy outside the app bundle so macOS does not add
+    # protected com.apple.macl metadata to the output. Keep the plist and Swift
+    # resource bundles next to it: the CLI uses them for its version and help.
+    mkdir cli-test
+    cp "$out/bin/whatcable" cli-test/whatcable
+    cp "$app/Contents/Info.plist" cli-test/
+    cp -R "$app/Contents/Resources/"*.bundle cli-test/
+
+    # These modes exit before hardware probing or launching the GUI.
+    cliVersion=$(cli-test/whatcable --version)
+    test "$cliVersion" = "$version"
+    cli-test/whatcable --help > help.txt
+    grep -F 'Usage: whatcable [options]' help.txt
+
+    runHook postInstallCheck
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
