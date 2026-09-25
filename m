From: "HugoMartel" <HugoMartel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocqide & rocqide-server packages
Date: Fri, 25 Sep 2026 22:37:54 +0000
Message-ID: <544993.rc4109176363@nixpkgs.nixlore.dev>
In-Reply-To: <544993.rc4062413392@nixpkgs.nixlore.dev>
References: <544993@nixpkgs.nixlore.dev> <544993.rc4062413392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544993#discussion_r4109176363
X-GitHub-Login: HugoMartel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocq-modules/rocqide-server/default.nix b/pkgs/development/rocq-modules/rocqide-server/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +  mkRocqDerivation,
> +  rocq-core,
> +  version ? null,
> +}:
> +
> +let
> +  # If the version is not set, use the rocq-core version
> +  version' = if isNull version then rocq-core.version else version;

Both were unfortunately not sufficient ;(

`rocq-core` appears to be defined using `version = "master"` in the derivations that fetch the upstream of `rocq-prover/rocq` but end up as `rocq-core-dev` with `version = dev` after the builds. Thus I needed more version checks to make it work. But it should be fixed now!

My solution may not be minimal but I feel that it is understandable and not too complicated without adding more maintainability burden for future releases.
