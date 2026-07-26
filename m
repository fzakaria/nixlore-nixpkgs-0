From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qui: configure via environment variables
Date: Sun, 26 Jul 2026 11:01:39 +0000
Message-ID: <533995.rc3652329703@nixpkgs.nixlore.dev>
In-Reply-To: <533995.patch.f03d4697d2b6@nixpkgs.nixlore.dev>
References: <533995@nixpkgs.nixlore.dev> <533995.patch.f03d4697d2b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533995#discussion_r3652329703
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qui.nix b/nixos/modules/services/torrent/qui.nix
> @@ -70,7 +108,12 @@ in
> [...]
>          };
>          type = submodule {
> -          freeformType = configFormat.type;
> +          freeformType = attrsOf (oneOf [
> +            bool
> +            int
> +            str
> +            (listOf str)

Should `externalPath`  also be part of this, to allow for potential non documented `File` options in the future.
