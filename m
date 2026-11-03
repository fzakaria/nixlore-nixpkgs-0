From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amethyst-mod-manager{,-unfree}: init at 2.6.1; python3Packages.libloot: init at 0.29.6
Date: Tue, 03 Nov 2026 22:31:44 +0000
Message-ID: <547296.rc4461238423@nixpkgs.nixlore.dev>
In-Reply-To: <547296.rc4454510622@nixpkgs.nixlore.dev>
References: <547296@nixpkgs.nixlore.dev> <547296.rc4454510622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547296#discussion_r4461238423
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amethyst-mod-manager/package.nix b/pkgs/by-name/am/amethyst-mod-manager/package.nix
> @@ -0,0 +1,161 @@
> [...]
> +  postPatch = ''
> +    patchShebangs src/version.py
> +
> +    substituteInPlace amethyst-mod-manager amethyst-mod-manager-cli \
> +        --replace-fail "exec python3" "exec ${python3Packages.python.interpreter}"
> +
> +    # amethyst_filegraph
> +    install ${finalAttrs.passthru.amethyst-filegraph}/lib/libamethyst_filegraph.so src/amethyst_filegraph.abi3.so

Copying the flake a bit:
```diff
diff --git a/pkgs/by-name/am/amethyst-mod-manager/package.nix b/pkgs/by-name/am/amethyst-mod-manager/package.nix
index bce38acff084..a8f2dc74896e 100644
--- a/pkgs/by-name/am/amethyst-mod-manager/package.nix
+++ b/pkgs/by-name/am/amethyst-mod-manager/package.nix
@@ -3,6 +3,7 @@
   bash,
   bubblewrap,
   cabextract,
+  cargo,
   curl,
   fetchFromGitHub,
   ffmpeg-headless,
@@ -13,7 +14,6 @@
   me3,
   meson,
   ninja,
-  nix-update-script,
   python3Packages,
   qt6,
   rustPlatform,
@@ -37,14 +37,28 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-WBJD122Mff9BTqmSWtVTNAwDLQmnChq/fPNLoJsVZzQ=";
   };
 
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      cargoRoot
+      ;
+    hash = "sha256-PGyUuwwU44/0lHfHEipgi5TxGyXbdDPar/mDqHLFsgM=";
+  };
+
+  cargoRoot = "native/amethyst_filegraph";
+
   patches = [
     ./disable-update-notifications.diff
   ];
 
   nativeBuildInputs = [
+    cargo
     meson
     ninja
     qt6.wrapQtAppsHook
+    rustPlatform.cargoSetupHook
   ];
 
   buildInputs = [
@@ -75,14 +89,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
     ++ lib.optional withLoot libloot;
 
   postPatch = ''
+    patchShebangs native/amethyst_filegraph/build.sh
     patchShebangs src/version.py
 
     substituteInPlace amethyst-mod-manager amethyst-mod-manager-cli \
         --replace-fail "exec python3" "exec ${python3Packages.python.interpreter}"
 
-    # amethyst_filegraph
-    install ${finalAttrs.passthru.amethyst-filegraph}/lib/libamethyst_filegraph.so src/amethyst_filegraph.abi3.so
-
     # get_tools_dir
     substituteInPlace src/Utils/wine/protontricks.py \
         --replace-fail '_get_tools_dir() / "winetricks"' 'Path("${lib.getExe winetricks}")' \
@@ -95,6 +107,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
             "'amethyst-mod-manager --nxm %u'"
   '';
 
+  preConfigure = ''
+    ./native/amethyst_filegraph/build.sh
+  '';
+
   runtimeInputs = [
     _7zz
     bash
@@ -133,22 +149,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   __structuredAttrs = true;
 
-  passthru = {
-    amethyst-filegraph = rustPlatform.buildRustPackage {
-      inherit (finalAttrs) src;
-      pname = "amethyst-filegraph";
-      version = "0.1.0";
-      sourceRoot = "${finalAttrs.src.name}/native/amethyst_filegraph";
-      cargoHash = "sha256-PGyUuwwU44/0lHfHEipgi5TxGyXbdDPar/mDqHLFsgM=";
-    };
-    updateScript = nix-update-script {
-      extraArgs = [
-        "--subpackage"
-        "amethyst-filegraph"
-      ];
-    };
-  };
-
   meta = {
     description = "Linux native mod manager for a variety of games";
     homepage = "https://github.com/ChrisDKN/Amethyst-Mod-Manager";

```
