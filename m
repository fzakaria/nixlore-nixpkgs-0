From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linuxPackages.nvidiaPackages: move the driver derivation into binaries.nix, find nvidia-settings data via XDG
Date: Mon, 19 Oct 2026 11:05:35 +0000
Message-ID: <519313.rc4313073216@nixpkgs.nixlore.dev>
In-Reply-To: <519313.rc4307236814@nixpkgs.nixlore.dev>
References: <519313@nixpkgs.nixlore.dev> <519313.rc4307236814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519313#discussion_r4313073216
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/nvidia-source-hashes/default.nix b/maintainers/scripts/nvidia-source-hashes/default.nix
> @@ -0,0 +1,286 @@
> [...]
> +  # contributes its `passthru` one level deep, and `tryEval` drops what fails.
> +  sourcesIn =
> +    system: namespace:
> +    let
> +      walk =
> +        inPassthru: path: value:
> +        let
> +          step = builtins.tryEval (

The read of a source now forces it with `deepSeq` inside the handler, so a `throw` that only surfaces when `hash` or `urls` is read is caught there. One limit worth knowing: `tryEval` only catches `throw` and `assert`, so a source with a missing attribute still aborts rather than being reported.
