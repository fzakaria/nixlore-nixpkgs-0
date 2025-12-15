From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] guitarix: move to by-name and refactor
Date: Mon, 15 Dec 2025 04:53:00 +0000
Message-ID: <470920.rc2617930505@nixpkgs.nixlore.dev>
In-Reply-To: <470920.patch.d304fa415953@nixpkgs.nixlore.dev>
References: <470920@nixpkgs.nixlore.dev> <470920.patch.d304fa415953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470920#discussion_r2617930505
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guitarix/package.nix b/pkgs/by-name/gu/guitarix/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +    if optimizationSupport != null then
> +      lib.warn ''`optimizationSupport` is deprecated in guitarix; use `enableOptimization` instead.'' optimizationSupport
> +    else
> +      false,
> +  enableNSM ? true, # Enables NSM support
> +  optimizationSupport ? null,
> +  withAvahi ? true,
> +  withBluez ? stdenv.hostPlatform.isLinux,

`platform` is set to linux.  The default is always `true`?
