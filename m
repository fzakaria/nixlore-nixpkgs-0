From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-llvm: init at unstable-2025-11-14
Date: Thu, 17 Sep 2026 19:58:52 +0000
Message-ID: <470035.rc4040926875@nixpkgs.nixlore.dev>
In-Reply-To: <470035.rc4030804525@nixpkgs.nixlore.dev>
References: <470035@nixpkgs.nixlore.dev> <470035.rc4030804525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470035#discussion_r4040926875
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-llvm/unwrapped.nix b/pkgs/by-name/in/intel-llvm/unwrapped.nix
> @@ -0,0 +1,323 @@
> [...]
> +    # We eval because flags is separated as shell-escaped strings.
> +    # We can't just split by space because it may contain escaped spaces,
> +    # so we just let bash handle it.
> +    # NOTE: We prepend, so that flags we set manually override what the build script does.
> +    eval "prependToVar cmakeFlags $flags"
> +
> +    # Remove the install prefix flag
> +    cmakeFlags=(''${cmakeFlags[@]/-DCMAKE_INSTALL_PREFIX=$NIX_BUILD_TOP\/source\/build\/install})

These lines are effectively dead code and can be removed.
