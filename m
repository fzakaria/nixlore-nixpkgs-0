From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chatgpt: preserve and verify the signed Darwin bundle
Date: Mon, 12 Oct 2026 23:44:37 +0000
Message-ID: <573413.patch.1b4b40ac0a69@nixpkgs.nixlore.dev>
In-Reply-To: <573413@nixpkgs.nixlore.dev>
References: <573413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573413/commits/1b4b40ac0a69b9b6ddc495c8b829c0195368cc9b
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/ch/chatgpt/check-darwin.py | 18 ++++++++++++
 pkgs/by-name/ch/chatgpt/package.nix     | 39 ++++++++++++++++++++-----
 2 files changed, 50 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/by-name/ch/chatgpt/check-darwin.py

diff --git a/pkgs/by-name/ch/chatgpt/check-darwin.py b/pkgs/by-name/ch/chatgpt/check-darwin.py
new file mode 100644
index 000000000000..c0f5360b8c6d
--- /dev/null
+++ b/pkgs/by-name/ch/chatgpt/check-darwin.py
@@ -0,0 +1,18 @@
+"""Check the vendor bundle identity and version without modifying it."""
+
+import plistlib
+import sys
+from pathlib import Path
+
+bundle = Path(sys.argv[1])
+with (bundle / "Contents/Info.plist").open("rb") as stream:
+    metadata = plistlib.load(stream)
+for field, expected in {
+    "CFBundleIdentifier": "com.openai.codex",
+    "CFBundleExecutable": "ChatGPT",
+    "CFBundleShortVersionString": sys.argv[2],
+}.items():
+    if metadata.get(field) != expected:
+        raise ValueError(
+            f"Unexpected {field}: {metadata.get(field)!r}, expected {expected!r}"
+        )
diff --git a/pkgs/by-name/ch/chatgpt/package.nix b/pkgs/by-name/ch/chatgpt/package.nix
index adb41649dc17..481534dd46ef 100644
--- a/pkgs/by-name/ch/chatgpt/package.nix
+++ b/pkgs/by-name/ch/chatgpt/package.nix
@@ -16,6 +16,9 @@
   dpkg,
   patchelf,
   unzip,
+  python3,
+  rcodesign,
+  file,
 
   # build inputs
   alsa-lib,
@@ -242,17 +245,38 @@ stdenv.mkDerivation (finalAttrs: {
       )}
   '';
 
-  dontStrip = isLinux;
-  dontPatchELF = isDarwin;
-  dontPatchShebangs = isDarwin;
+  dontStrip = true;
+  # The vendor-signed bundle must survive installation byte for byte.
+  # The external launcher is already generated during installPhase.
+  dontPatch = isDarwin;
+  dontConfigure = isDarwin;
+  dontBuild = isDarwin;
+  dontUpdateAutotoolsGnuConfigScripts = isDarwin;
+  dontFixup = isDarwin;
 
   doInstallCheck = true;
-  nativeInstallCheckInputs = [
-    versionCheckHook
-    writableTmpDirAsHomeHook
-  ];
+  # Inspect the signed Darwin bundle without executing it in the build sandbox.
+  # Linux still exercises the application launcher with --version.
+  nativeInstallCheckInputs =
+    lib.optionals isLinux [
+      versionCheckHook
+      writableTmpDirAsHomeHook
+    ]
+    ++ lib.optionals isDarwin [
+      python3
+      rcodesign
+      file
+    ];
   versionCheckKeepEnvironment = [ "HOME" ];
 
+  preInstallCheck = lib.optionalString isDarwin ''
+    bundle="$out/Applications/ChatGPT.app"
+    diff -r ChatGPT.app "$bundle"
+    python3 ${./check-darwin.py} "$bundle" "${finalAttrs.version}"
+    file "$bundle/Contents/MacOS/ChatGPT" | grep -F arm64
+    rcodesign verify "$bundle/Contents/MacOS/ChatGPT"
+  '';
+
   passthru = {
     updateScript = ./update.sh;
     sources = lib.importJSON ./source.json;
@@ -274,5 +298,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.attrNames finalAttrs.passthru.sources;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     mainProgram = if isDarwin then "ChatGPT" else "chatgpt";
+    mainDarwinApp = "ChatGPT.app";
   };
 })
