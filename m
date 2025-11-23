From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 1.0.78 -> 1.0.104
Date: Sun, 23 Nov 2025 18:51:19 +0000
Message-ID: <460710.rc2554257386@nixpkgs.nixlore.dev>
In-Reply-To: <460710.rc2554133819@nixpkgs.nixlore.dev>
References: <460710@nixpkgs.nixlore.dev> <460710.rc2554133819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460710#discussion_r2554257386
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -43,35 +42,51 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> 
>      installPhase = ''
>        runHook preInstall
> 
> -      mkdir -p $out/node_modules
> -      cp -R ./node_modules $out
> +      mkdir -p $out
> +      while IFS= read -r dir; do

Ah, sorry, in my defence, it *was* hard to read.

For (my own, mostly) future reference, the equivalent `rsync` command implementation would need to be (I think):
```sh
mkdir -p "$out"
rsync --archive \
--prune-empty-dirs \
--include='*/' \
--include='**/node_modules/***' \
--exclude='*' \
./ "$out/"
```

Getting all of the `node_modules` directories whilst preserving their folder structure is pretty clever, doing it with `rsync` will be easier for onboarding new maintainers :)

(edit1: add `**/` prefix before `node_modules` to find them at any depth, & command style)
