From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgConfigCheckHook: fix pkg-config propagation
Date: Mon, 09 Nov 2026 06:42:56 +0000
Message-ID: <585253.rc4510070184@nixpkgs.nixlore.dev>
In-Reply-To: <585253.rc4509964907@nixpkgs.nixlore.dev>
References: <585253@nixpkgs.nixlore.dev> <585253.rc4509964907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585253#discussion_r4510070184
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkgConfigCheckHook/package.nix b/pkgs/by-name/pk/pkgConfigCheckHook/package.nix
> @@ -9,7 +9,10 @@
>  makeSetupHook {
>    name = "pkg-config-check-hook";
>  
> -  propagatedNativeBuildInputs = [ buildPackages.pkg-config ];
> +  # setupHooks go in nativeBuildInputs (or nativeInstallCheckInputs), so their
> +  # propagatedBuildInputs go into the consumers' nativeBuildInputs
> +  # see makeSetupHook docs
> +  propagatedBuildInputs = [ buildPackages.pkg-config ];

right, sorry, 2am here
