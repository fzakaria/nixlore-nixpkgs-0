From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zswap: Address multiple issues with zswap configuration
Date: Fri, 08 May 2026 08:11:29 +0000
Message-ID: <517915.rc3207322219@nixpkgs.nixlore.dev>
In-Reply-To: <517915.patch.1113d0cb1d4c@nixpkgs.nixlore.dev>
References: <517915@nixpkgs.nixlore.dev> <517915.patch.1113d0cb1d4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517915#discussion_r3207322219
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/zswap.nix b/nixos/modules/system/boot/zswap.nix
> @@ -108,18 +115,33 @@ in
> [...]
> +      defaultText = literalExpression "config.services.swapspace.enable";
> +      description = ''
> +        Zswap requires a swap device to work properly. By default, the zswap
> +        module checks for an entry in 'swapDevices' to ensure this condition
> +        is met. However, some setups add swap devices dynamically, such as with
> +        GPT partition auto discovery or 'services.swapspace'.
> +
> +        Set this value to true to assert that a swap device will be added

Maybe replacing assertion with a warning to reduce the requirement of `dynamicSwap` option could be a simpler solution?
