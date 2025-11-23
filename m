From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 1.0.78 -> 1.0.104
Date: Sun, 23 Nov 2025 16:58:23 +0000
Message-ID: <460710.rc2554203442@nixpkgs.nixlore.dev>
In-Reply-To: <460710.rc2554133819@nixpkgs.nixlore.dev>
References: <460710@nixpkgs.nixlore.dev> <460710.rc2554133819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460710#discussion_r2554203442
X-GitHub-Login: delafthi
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

Looking at this `rsync` command I don't think that is an equivalent (mainly because of the exclude argument). This loop basically installs all `node_modules` directories to the `$out` folder maintaining the folder structure. This is necessary for buns new isolated installs. However, using `rsync` is a good idea.
