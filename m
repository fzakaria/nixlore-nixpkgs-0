From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tarball: generate packages.json in nix
Date: Thu, 06 Nov 2025 17:50:41 +0000
Message-ID: <451424.rc2500140305@nixpkgs.nixlore.dev>
In-Reply-To: <451424.patch.e6fd1262842e@nixpkgs.nixlore.dev>
References: <451424@nixpkgs.nixlore.dev> <451424.patch.e6fd1262842e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451424#discussion_r2500140305
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/make-tarball.nix b/pkgs/top-level/make-tarball.nix
> @@ -44,11 +51,7 @@ pkgs.releaseTools.sourceTarball {
>    checkPhase = ''
>      echo "generating packages.json"
>  
> -    (
> -      echo -n '{"version":2,"packages":'
> -      NIX_STATE_DIR=$TMPDIR NIX_PATH= nix-env -f $src -qa --meta --json --show-trace --arg config 'import ${./packages-config.nix}'
> -      echo -n '}'
> -    ) | sed "s|$src/||g" | jq -c > packages.json

The evaluation of `packages.json` takes quite some time - and I believe this should run at *build time*, not at *eval time* (for hydra). I think this could still use the `packages-info.nix` file, but you should call `nix` here in the build, I believe, even when it's not nix-env anymore.
