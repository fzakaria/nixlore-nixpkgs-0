From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amethyst-mod-manager{,-unfree}: init at 2.6.1; python3Packages.libloot: init at 0.29.6
Date: Thu, 05 Nov 2026 14:49:35 +0000
Message-ID: <547296.rc4481918785@nixpkgs.nixlore.dev>
In-Reply-To: <547296.rc4454510622@nixpkgs.nixlore.dev>
References: <547296@nixpkgs.nixlore.dev> <547296.rc4454510622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547296#discussion_r4481918785
X-GitHub-Login: MattSturgeon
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


> > (From nix-update docs). I have a feeling this is just poorly worded, and what it means to say is that the subpackage must be available as an attribute of the main derivation. That could be a passthru attr, or a normal drv attr. But maybe I'm wrong.
>
> Not sure how it would work within the CI. But if you're doing it manually, which I do with a `nix-update -u amethyst-mod-manager`, then you'll quickly see it completely breaks without that `passthru` component. You could be right that it doesn't have to be passed through via `passthru` haven't tested that.

Testing locally with:

Patch
```diff
commit 4f39d437b961cc2e107d572cd2559aab1ecd9af9
Author: Matt Sturgeon <matt@sturgeon.me.uk>
Date:   Thu Nov 5 14:29:24 2026 +0000

    amethyst-mod-manager.amethyst-filegraph: move out of passthru

diff --git a/pkgs/by-name/am/amethyst-mod-manager/package.nix b/pkgs/by-name/am/amethyst-mod-manager/package.nix
index bce38acff084..602ead6b7b6d 100644
--- a/pkgs/by-name/am/amethyst-mod-manager/package.nix
+++ b/pkgs/by-name/am/amethyst-mod-manager/package.nix
@@ -81,7 +81,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
         --replace-fail "exec python3" "exec ${python3Packages.python.interpreter}"
 
     # amethyst_filegraph
-    install ${finalAttrs.passthru.amethyst-filegraph}/lib/libamethyst_filegraph.so src/amethyst_filegraph.abi3.so
+    install ${finalAttrs.amethyst-filegraph}/lib/libamethyst_filegraph.so src/amethyst_filegraph.abi3.so
 
     # get_tools_dir
     substituteInPlace src/Utils/wine/protontricks.py \
@@ -133,14 +133,15 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   __structuredAttrs = true;
 
+  amethyst-filegraph = rustPlatform.buildRustPackage {
+    inherit (finalAttrs) src;
+    pname = "amethyst-filegraph";
+    version = "0.1.0";
+    sourceRoot = "${finalAttrs.src.name}/native/amethyst_filegraph";
+    cargoHash = "sha256-PGyUuwwU44/0lHfHEipgi5TxGyXbdDPar/mDqHLFsgM=";
+  };
+
   passthru = {
-    amethyst-filegraph = rustPlatform.buildRustPackage {
-      inherit (finalAttrs) src;
-      pname = "amethyst-filegraph";
-      version = "0.1.0";
-      sourceRoot = "${finalAttrs.src.name}/native/amethyst_filegraph";
-      cargoHash = "sha256-PGyUuwwU44/0lHfHEipgi5TxGyXbdDPar/mDqHLFsgM=";
-    };
     updateScript = nix-update-script {
       extraArgs = [
         "--subpackage"
```
And running the update via:
```console
$ nix-shell maintainers/scripts/update.nix --argstr package amethyst-mod-manager

Going to be running update for following packages:
 - amethyst-mod-manager-2.6.0

Press Enter key to continue...

Running update for:
Enqueuing group of 1 packages
 - amethyst-mod-manager-2.6.0: UPDATING ...
 - amethyst-mod-manager-2.6.0: DONE.

Packages updated!
```
or
```console
$ nix run nixpkgs#nix-update -- -u amethyst-mod-manager
$ nix-instantiate --eval --json --strict /nix/store/3d35np2dckjal30pbky44774cka4n3lj-nix-update-1.16.0/lib/python3.14/site-packages/nix_update/eval.nix --argstr importPath /home/matt/nixpkgs/pr --argstr attribute '["amethyst-mod-manager"]' --arg isFlake false --arg sanitizePositions true
$ nix-shell --extra-experimental-features 'flakes nix-command' /home/matt/nixpkgs/pr/maintainers/scripts/update.nix --argstr package amethyst-mod-manager --argstr skip-prompt true
this derivation will be built:
  /nix/store/ll0qag1rb25hhkyk8ircimwincfy09ij-packages.json.drv
building '/nix/store/ll0qag1rb25hhkyk8ircimwincfy09ij-packages.json.drv'...
structuredAttrs is enabled

Going to be running update for following packages:
 - amethyst-mod-manager-2.6.0


Running update for:
Enqueuing group of 1 packages
 - amethyst-mod-manager-2.6.0: UPDATING ...
 - amethyst-mod-manager-2.6.0: DONE.

Packages updated!
$ nix-instantiate --eval --json --strict /nix/store/3d35np2dckjal30pbky44774cka4n3lj-nix-update-1.16.0/lib/python3.14/site-packages/nix_update/eval.nix --argstr importPath /home/matt/nixpkgs/pr --argstr attribute '["amethyst-mod-manager"]' --arg isFlake false --arg sanitizePositions true
Package maintainers:
  - RoGreat (@RoGreat)
$ git -C /home/matt/nixpkgs/pr diff -- /home/matt/nixpkgs/pr/pkgs/by-name/am/amethyst-mod-manager
```
seems to be working correctly, so my earlier guess that nix-update needs an _attribute_ (not necessarily a passthru attribute) seems correct.

---

To explain a bit: unless nix-update is explicitly reading the content of `passthru` (which it shouldn't; passthru is an implementation detail), it has no way to distinguish between derivation attrs and passthru attrs. The only reason `passthru` exists in the first place, is to allow adding attributes to the package which _are not_ seen by the actual derivation; this allows adding things to the package without causing the derivation to be rebuilt. Behind the scenes, mkDerivation essentially just does `derivation // passthru` after resolving any overrideAttrs.

---

I intentionally kept the above patch very simple (only moving the attr out of passthrough). To really take advantage of it being a 'normal' derivation attr, you'd also do:

Patch
```diff
commit 5d1340e9f0bab98c23463c5c59048d5492e6e2ba
Author: Matt Sturgeon <matt@sturgeon.me.uk>
Date:   Thu Nov 5 14:45:11 2026 +0000

    amethyst-mod-manager.amethyst_filegraph: read via shell variable

diff --git a/pkgs/by-name/am/amethyst-mod-manager/package.nix b/pkgs/by-name/am/amethyst-mod-manager/package.nix
index 602ead6b7b6d..81614a26980a 100644
--- a/pkgs/by-name/am/amethyst-mod-manager/package.nix
+++ b/pkgs/by-name/am/amethyst-mod-manager/package.nix
@@ -81,7 +81,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
         --replace-fail "exec python3" "exec ${python3Packages.python.interpreter}"
 
     # amethyst_filegraph
-    install ${finalAttrs.amethyst-filegraph}/lib/libamethyst_filegraph.so src/amethyst_filegraph.abi3.so
+    install "$amethyst_filegraph"/lib/libamethyst_filegraph.so src/amethyst_filegraph.abi3.so
 
     # get_tools_dir
     substituteInPlace src/Utils/wine/protontricks.py \
@@ -133,7 +133,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   __structuredAttrs = true;
 
-  amethyst-filegraph = rustPlatform.buildRustPackage {
+  amethyst_filegraph = rustPlatform.buildRustPackage {
     inherit (finalAttrs) src;
     pname = "amethyst-filegraph";
     version = "0.1.0";
@@ -145,7 +145,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     updateScript = nix-update-script {
       extraArgs = [
         "--subpackage"
-        "amethyst-filegraph"
+        "amethyst_filegraph"
       ];
     };
   };
```
