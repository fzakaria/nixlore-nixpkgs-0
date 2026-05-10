From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zswap: Address multiple issues with zswap configuration
Date: Sun, 10 May 2026 05:50:24 +0000
Message-ID: <517915.rc3214389317@nixpkgs.nixlore.dev>
In-Reply-To: <517915.rc3207322219@nixpkgs.nixlore.dev>
References: <517915@nixpkgs.nixlore.dev> <517915.rc3207322219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517915#discussion_r3214389317
X-GitHub-Login: LRFLEW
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

> Maybe keep it hidden/internal ...?

As in make `boot.zswap.dynamicSwap` hidden/internal? Maybe, though I'm not sure how much benefit that would have. I'm not sure "internal" is the right call (as it's only really useful as an option set by the end-user), but I could see adding `visible = false;` to the option. I'm just not certain about it. It would hide it from the manual, which could make it harder for users that need it to see it. That being said, the updated assert message mentions the option, so maybe that's enough...
