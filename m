From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trezor: 0.13.10 -> 0.20.0
Date: Sun, 26 Oct 2025 13:01:52 +0000
Message-ID: <455630.rc2463792904@nixpkgs.nixlore.dev>
In-Reply-To: <455630.rc2463110369@nixpkgs.nixlore.dev>
References: <455630@nixpkgs.nixlore.dev> <455630.rc2463110369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455630#discussion_r2463792904
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trezor/default.nix b/pkgs/development/python-modules/trezor/default.nix
> @@ -39,12 +42,17 @@ buildPythonPackage rec {
> [...]
>      shamir-mnemonic
>      slip10
>      typing-extensions
>    ]
> -  ++ lib.optionals stdenv.hostPlatform.isLinux [ trezor-udev-rules ];
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [
> +    bleak
> +    trezor-udev-rules

The udev rules have no business being in `environment.systemPackages`.
Write a NixOS module if you want a one-liner that installs the package and the udev rules.
