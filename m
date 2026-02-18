From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prpll: init at 0.15
Date: Wed, 18 Feb 2026 21:36:38 +0000
Message-ID: <491543.rc2824582224@nixpkgs.nixlore.dev>
In-Reply-To: <491543.patch.20f869c791fe@nixpkgs.nixlore.dev>
References: <491543@nixpkgs.nixlore.dev> <491543.patch.20f869c791fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491543#discussion_r2824582224
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prpll/package.nix b/pkgs/by-name/pr/prpll/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    substituteInPlace src/common.h \
> +      --replace-fail "__float128" "_Float128"
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 build-release/prpll $out/bin/prpll

nit: `installBin` is probably preferred, here.
