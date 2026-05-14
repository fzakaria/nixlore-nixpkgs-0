From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codex-acp: co-build codex in passthru tests
Date: Thu, 14 May 2026 00:51:16 +0000
Message-ID: <516784.rc3238315779@nixpkgs.nixlore.dev>
In-Reply-To: <516784.patch.3b2def178336@nixpkgs.nixlore.dev>
References: <516784@nixpkgs.nixlore.dev> <516784.patch.3b2def178336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516784#discussion_r3238315779
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex-acp/package.nix b/pkgs/by-name/co/codex-acp/package.nix
> @@ -23,21 +24,23 @@ let
> [...]
>  
> -  # fetchCargoVendor only keeps the individual git crate subtrees, so restore
> -  # the workspace-root file that codex-core includes via ../../../../node-version.txt.
> +  # fetchCargoVendor only keeps the individual git crate subtrees. Older Codex
> +  # crates included this workspace-root file from codex-core.
>    postPatch = ''
> -    cp ${codexSrc}/codex-rs/node-version.txt "$cargoDepsCopy/source-git-0/node-version.txt"
> +    if [ -e ${codexSrc}/codex-rs/node-version.txt ]; then

I don't think we support older versions, do we? So we can drop the condition.
