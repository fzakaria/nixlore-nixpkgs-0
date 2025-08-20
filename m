From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tsduck: 3.40-4165 -> 3.41-4299
Date: Wed, 20 Aug 2025 10:23:17 +0000
Message-ID: <432115.rc2287709555@nixpkgs.nixlore.dev>
In-Reply-To: <432115.patch.7d7691eb2ab9@nixpkgs.nixlore.dev>
References: <432115@nixpkgs.nixlore.dev> <432115.patch.7d7691eb2ab9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432115#discussion_r2287709555
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/tsduck/package.nix b/pkgs/by-name/ts/tsduck/package.nix
> @@ -67,13 +71,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ];
>  
>    # remove tests which break the sandbox
>    patches = [ ./tests.patch ];
>    checkTarget = "test";
>    doCheck = true;
> -  doInstallCheck = true;
> +  doInstallCheck = false;

What's the reason for this? We include `udevCheckHook` to check the udev rules of the package, but it won't run when we disable the install checks.
