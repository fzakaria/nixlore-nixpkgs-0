From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zswap: Address multiple issues with zswap configuration
Date: Thu, 14 May 2026 03:19:17 +0000
Message-ID: <517915.rc3238856129@nixpkgs.nixlore.dev>
In-Reply-To: <517915.rc3207322219@nixpkgs.nixlore.dev>
References: <517915@nixpkgs.nixlore.dev> <517915.rc3207322219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517915#discussion_r3238856129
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

I went ahead and made `boot.zswap.dynamicSwap` hidden, which should reduce confusion from it appearing in the options search. We can *also* change this to a warning, rather than an assert, but I think that can also be said for some of the other checks in this file (eg. the `zramSwap.enable && boot.zswap.enable` check could be a warning), so I think this is fine as-is. @luochen1990 Do you mind taking another look at this and either making the review comments as resolved or leaving a new comment? If possible, I would like to see this merged before the 26.05 branch-off on the 18th, but I would also understand if it doesn't make that deadline.
