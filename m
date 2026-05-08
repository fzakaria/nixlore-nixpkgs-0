From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zswap: Address multiple issues with zswap configuration
Date: Fri, 08 May 2026 12:00:57 +0000
Message-ID: <517915.rc3208494545@nixpkgs.nixlore.dev>
In-Reply-To: <517915.rc3207322219@nixpkgs.nixlore.dev>
References: <517915@nixpkgs.nixlore.dev> <517915.rc3207322219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517915#discussion_r3208494545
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

> Maybe replacing assertion with a warning ... could be a simpler solution?

Maybe, but I agree with @Electrostasy that creating warnings on every rebuild is a bad idea. (It's usually not a good idea to get users used to ignoring warnings). Whether it's an assertion or a warning, I do thing there should be *some* means of "turning it off". I do agree that adding an option specifically for it isn't an *elegant* solution, but it's a functional one.

The other option I see is to simply remove the assertion altogether. Arguably, having a swap device isn't a requirement for **enabling** zswap, but only a requirement for zswap to do anything once enabled. In that way, I could see an argument that knowing to add a swap device is an expectation of the user, and not something that needs to be enforced by the module. I wouldn't call this solution ideal either, but it *is* an option.
