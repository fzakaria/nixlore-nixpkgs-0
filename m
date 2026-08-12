From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomuks-{web,desktop}: synchronize updating gomuks-desktop with gomuks-web
Date: Wed, 12 Aug 2026 22:34:06 +0000
Message-ID: <547270.rc3770840475@nixpkgs.nixlore.dev>
In-Reply-To: <547270.patch.964489f4bdb7@nixpkgs.nixlore.dev>
References: <547270@nixpkgs.nixlore.dev> <547270.patch.964489f4bdb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547270#discussion_r3770840475
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gomuks-web/package.nix b/pkgs/by-name/go/gomuks-web/package.nix
> @@ -76,14 +82,51 @@ buildGoModule (finalAttrs: {
> [...]
> +      name = "gomuks-desktop-electron-updater";
> +      runtimeInputs = [
> +        nix
> +        jq
> +      ];
> +      runtimeEnv = {
> +        PNAME = finalAttrs.pname; # we actually don't care as `-desktop` inherits the source
> +        PKG_DIR = toString ./.; # nixpkgs-vet complains if we refer to a file outside this dir

I think you could handle this with `git rev-parse --show-toplevel`, smth like:

```diff
diff --git a/pkgs/by-name/go/gomuks-web/package.nix b/pkgs/by-name/go/gomuks-web/package.nix
index d66fb6968e0a..2d596b96d693 100644
--- a/pkgs/by-name/go/gomuks-web/package.nix
+++ b/pkgs/by-name/go/gomuks-web/package.nix
@@ -13,6 +13,7 @@
   nix-update-script,
   nix,
   jq,
+  gitMinimal,
 }:
 
 buildGoModule (finalAttrs: {
@@ -91,18 +92,21 @@ buildGoModule (finalAttrs: {
       runtimeInputs = [
         nix
         jq
+        gitMinimal
       ];
       runtimeEnv = {
         PNAME = finalAttrs.pname; # we actually don't care as `-desktop` inherits the source
-        PKG_DIR = toString ./.; # nixpkgs-vet complains if we refer to a file outside this dir
       };
       text = ''
         set -euo pipefail
 
+        nixpkgs_root="$(git rev-parse --show-toplevel)"
         new_src="$(nix-build --attr "pkgs.$PNAME.src" --no-out-link)/desktop"
         new_electron_major="$(jq -r '.devDependencies.electron' "$new_src/package.json" | cut -d. -f1)"
 
-        sed -i -E "s/electron_[0-9]+/electron_$new_electron_major/g" "$PKG_DIR/../gomuks-desktop/package.nix"
+        sed -i -E \
+          "s/electron_[0-9]+/electron_$new_electron_major/g" \
+          "$nixpkgs_root/pkgs/by-name/go/gomuks-desktop/package.nix"
       '';
     }))
     (nix-update-script {

```
