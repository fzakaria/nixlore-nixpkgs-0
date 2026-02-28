From: "xinyangli" <xinyangli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rsshub: 0-unstable-2025-11-28 -> 0-unstable-2026-03-03
Date: Sat, 28 Feb 2026 16:28:15 +0000
Message-ID: <494785.rc2867620795@nixpkgs.nixlore.dev>
In-Reply-To: <494785.patch.e636ec423b22@nixpkgs.nixlore.dev>
References: <494785@nixpkgs.nixlore.dev> <494785.patch.e636ec423b22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494785#discussion_r2867620795
X-GitHub-Login: xinyangli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rsshub/package.nix b/pkgs/by-name/rs/rsshub/package.nix
> @@ -57,13 +75,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        --set "NODE_ENV" "production" \
>        --set "NO_LOGFILES" "true" \
> -      --set "TSX_TSCONFIG_PATH" "$out/lib/rsshub/tsconfig.json" \
> -      --append-flags "$out/lib/rsshub/dist/index.mjs"
> +      --add-flags "$out/lib/rsshub/dist/index.mjs"
>    '';
>  
> +  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch=master" ]; };

Just tested the update script locally. I think maybe we need [unstableGitUpdater](https://github.com/NixOS/nixpkgs/blob/master/pkgs/common-updater/unstable-updater.nix) here instead of the regular one? It currently only updates rev and hash of `src`, but `version`.

Result of `nix-shell maintainers/scripts/update.nix --argstr path rsshub`

```diff
diff --git a/pkgs/by-name/rs/rsshub/package.nix b/pkgs/by-name/rs/rsshub/package.nix
index 8fd1bc31451a..c97bccb6a4cc 100644
--- a/pkgs/by-name/rs/rsshub/package.nix
+++ b/pkgs/by-name/rs/rsshub/package.nix
@@ -17,8 +17,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "DIYgod";
     repo = "RSSHub";
-    rev = "1acb8057995a446574827b6e3e756de462e8f6be";
-    hash = "sha256-I89mEL93rktDZdeSCQp6N6JCp7k93jvKS74ALXz6GUs=";
+    rev = "e935df5bc62cc49f699d2293c3e8c5b95a56ad47";
+    hash = "sha256-62Py/896agHdwdhHnePUvLsd2trbDp/bj4XYYKykg8A=";
   };

   patches = [
```
