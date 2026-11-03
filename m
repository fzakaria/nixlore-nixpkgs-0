From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amethyst-mod-manager{,-unfree}: init at 2.6.1; python3Packages.libloot: init at 0.29.6
Date: Tue, 03 Nov 2026 21:57:52 +0000
Message-ID: <547296.rc4460931571@nixpkgs.nixlore.dev>
In-Reply-To: <547296.rc4454510622@nixpkgs.nixlore.dev>
References: <547296@nixpkgs.nixlore.dev> <547296.rc4454510622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547296#discussion_r4460931571
X-GitHub-Login: keenanweaver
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

My understanding is that `nix-update-script` transitively updates stuff in `passthru`--that's the reason I suggested the change. If it's not best practice, I apologize. If that's better, let's do that instead.

``` diff
--- a/pkgs/by-name/am/amethyst-mod-manager/package.nix
+++ b/pkgs/by-name/am/amethyst-mod-manager/package.nix
@@ -81,7 +81,7 @@
         --replace-fail "exec python3" "exec ${python3Packages.python.interpreter}"

     # amethyst_filegraph
-    install ${finalAttrs.passthru.amethyst-filegraph}/lib/libamethyst_filegraph.so src/amethyst_filegraph.abi3.so
+    install "$amethyst_filegraph"/lib/libamethyst_filegraph.so src/amethyst_filegraph.abi3.so

     # get_tools_dir
     substituteInPlace src/Utils/wine/protontricks.py \
@@ -95,6 +95,14 @@
             "'amethyst-mod-manager --nxm %u'"
   '';

+  amethyst_filegraph = rustPlatform.buildRustPackage {
+    inherit (finalAttrs) src;
+    pname = "amethyst-filegraph";
+    version = "0.1.0";
+    sourceRoot = "${finalAttrs.src.name}/native/amethyst_filegraph";
+    cargoHash = "sha256-PGyUuwwU44/0lHfHEipgi5TxGyXbdDPar/mDqHLFsgM=";
+  };
+
   runtimeInputs = [
     _7zz
     bash
@@ -133,20 +141,11 @@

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
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--subpackage"
+      "amethyst_filegraph"
+    ];
   };

   meta = {

```
