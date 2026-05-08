From: "Electrostasy" <Electrostasy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zswap: Address multiple issues with zswap configuration
Date: Fri, 08 May 2026 10:52:13 +0000
Message-ID: <517915.rc3208165637@nixpkgs.nixlore.dev>
In-Reply-To: <517915.rc3207322219@nixpkgs.nixlore.dev>
References: <517915@nixpkgs.nixlore.dev> <517915.rc3207322219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517915#discussion_r3208165637
X-GitHub-Login: Electrostasy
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

Would that not leave users that have GPT partition auto discovery or `services.swapspace` enabled with warnings on every rebuild?

The `boot.zswap.dynamicSwap` option reminds me of [`boot.initrd.luks.forceLuksSupportInInitrd`](https://github.com/NixOS/nixpkgs/blob/1c61a202a8f2407f15a647f5f2c68f828970bb97/nixos/modules/system/boot/luksroot.nix#L669), which is tangentially related - if no LUKS devices are configured, when enabled, it adds the necessary kernel modules etc. to the initrd anyway. It is useful if GPT partition auto discovery is used with a LUKS encrypted root partition, but it certainly does not seem to be intended for that usecase.

That being said, I'm not sure if replacing the assertion with another option is a good idea either. Maybe keep it hidden/internal as a workaround for more niche setups?
