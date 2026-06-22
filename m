From: "andrew-isakov" <andrew-isakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vscode-1.125.1
Date: Mon, 22 Jun 2026 09:20:36 +0000
Message-ID: <534149.c4766771182@nixpkgs.nixlore.dev>
In-Reply-To: <534149@nixpkgs.nixlore.dev>
References: <534149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534149#issuecomment-4766771182
X-GitHub-Login: andrew-isakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qwen make diff:
```diff
diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index 706924fa87b2..f54912c327ce 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -38,6 +38,10 @@
   webkitgtk_4_1,
   ripgrep,
   which,
+  libxtst,
+  libjpeg,
+  pipewire,
+  libei,
 
   # needed to fix "Save as Root"
   asar,
@@ -256,6 +260,10 @@ stdenv.mkDerivation (
       systemdLibs
       webkitgtk_4_1
       libxkbfile
+      libxtst
+      libjpeg
+      pipewire
+      libei
     ];
 
     runtimeDependencies = lib.optionals stdenv.hostPlatform.isLinux [
@@ -264,6 +272,10 @@ stdenv.mkDerivation (
       libdbusmenu
       wayland
       libsecret
+      libxtst
+      libjpeg
+      pipewire
+      libei
     ];
 
     nativeBuildInputs = [
@@ -287,6 +299,7 @@ stdenv.mkDerivation (
     # available at runtime for libmsalruntime.so (Microsoft Authentication).
     autoPatchelfIgnoreMissingDeps = lib.optionals stdenv.hostPlatform.isLinux [
       "libwebkit2gtk-4.1.so.0"
+      "libjpeg.so.8"
     ];
     appendRunpaths = lib.optionals stdenv.hostPlatform.isLinux [
       "${webkitgtk_4_1}/lib"
@@ -467,6 +480,19 @@ stdenv.mkDerivation (
           --add-needed ${lib.getLib openssl}/lib/libssl.so \
           $out/lib/vscode/resources/app/node_modules/@vscode/vsce-sign/bin/vsce-sign
       '')
+  + ''
+    # Remove libjpeg.so.62 from computer.node's DT_NEEDED: nixpkgs provides
+    # libjpeg-turbo 3.x (soname=libjpeg.so.62, exports LIBJPEG_6.2), but
+    # computer.node was compiled against turbo 2.x (LIBJPEG_8.0). Since these
+    # versioned symbols are incompatible, we drop the DT_NEEDED entry entirely.
+    # Copilot's screen-capture feature will fail gracefully at runtime if invoked
+    # and the jpeg library isn't available via nix-ld or LD_LIBRARY_PATH.
+    local _node_path="$out/lib/${libraryName}/resources/app/extensions/copilot/node_modules/@github/copilot/sdk/prebuilds/linux-x64/computer.node"
+    if [ -f "$_node_path" ]; then
+      patchelf --replace-needed libjpeg.so.8 libjpeg.so.62 "$_node_path"
+      patchelf --remove-needed libjpeg.so.62 "$_node_path"
+    fi
+  ''
     );
 
     inherit meta;
diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
index dd0cac8c2683..4be09a4114b7 100644
--- a/pkgs/applications/editors/vscode/vscode.nix
+++ b/pkgs/applications/editors/vscode/vscode.nix
@@ -35,7 +35,7 @@ let
 
   hash =
     {
-      x86_64-linux = "sha256-L0o9+vxfAkmtOHJvmf0G8WIbp3bXjAuuIAtTtFvbwjQ=";
+      x86_64-linux = "sha256-EZ3WDviY6hQJ+wFgq5UI6gn4rmxB0wWLk2rrAH4qsiM=";
       x86_64-darwin = "sha256-WYcRDrFLEjwyQhVdNASz3JUQlLuubDuPjBXa/ROs3h8=";
       aarch64-linux = "sha256-3CBrenqZs35gMWmVtI//4w0JGSKP8cbu3cJH14P4aEU=";
       aarch64-darwin = "sha256-0JVfgcYxgdaeWfeGFrfG3qxpWHilQte/dLiW33yxm8o=";
@@ -45,7 +45,7 @@ let
 
   # Please backport all compatible updates to the stable release.
   # This is important for the extension ecosystem.
-  version = "1.124.2";
+  version = "1.125.1";
 
   # The update server (update.code.visualstudio.com) expects the version path
   # segment in X.Y.Z form, so we normalize X.Y to X.Y.0 (e.g. "1.110" → "1.110.0").
```
its works! also, new copilot needs libjpeg.so.8
