From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] music-assistant: 2.8.7 -> 2.9.4
Date: Sun, 14 Jun 2026 01:02:46 +0000
Message-ID: <523179.rc3408837077@nixpkgs.nixlore.dev>
In-Reply-To: <523179.rc3408635435@nixpkgs.nixlore.dev>
References: <523179@nixpkgs.nixlore.dev> <523179.rc3408635435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523179#discussion_r3408837077
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
> @@ -175,31 +183,57 @@ pythonPackages.buildPythonApplication rec {
> [...]
> +      "ytmusic"
>      ]);
>  
> +  preCheck = ''
> +    export NUMBA_CACHE_DIR=$(mktemp -d)
> +    mkdir -p $HOME/.cache/torch/hub/checkpoints/
> +    cp ${pythonPackages.beat-this.passthru.small0Ckpt} $HOME/.cache/torch/hub/checkpoints/beat_this-small0.ckpt
> +  '';

I've added a comment that it is from smart_fades
