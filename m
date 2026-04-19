From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] cockpit-zfs, fzf-zsh-plugin, jmc2obj, melos: add update script and update
Date: Sun, 19 Apr 2026 20:09:09 +0000
Message-ID: <499297.rc3107432985@nixpkgs.nixlore.dev>
In-Reply-To: <499297.patch.cb39a7f717ba@nixpkgs.nixlore.dev>
References: <499297@nixpkgs.nixlore.dev> <499297.patch.cb39a7f717ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499297#discussion_r3107432985
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cockpit-zfs/package.nix b/pkgs/by-name/co/cockpit-zfs/package.nix
> @@ -50,9 +53,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> +  disallowedRequisites = [ finalAttrs.offlineCache ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
>    passthru.cockpitPath = [
>      acl
>      bash

Overwriting patchPhase is an anti pattern and breaks patches.
