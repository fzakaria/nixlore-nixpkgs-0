From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trezor: 0.13.10 -> 0.20.0
Date: Sun, 26 Oct 2025 10:58:26 +0000
Message-ID: <455630.rc2463731482@nixpkgs.nixlore.dev>
In-Reply-To: <455630.rc2463110291@nixpkgs.nixlore.dev>
References: <455630@nixpkgs.nixlore.dev> <455630.rc2463110291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455630#discussion_r2463731482
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trezor/default.nix b/pkgs/development/python-modules/trezor/default.nix
> @@ -39,12 +42,17 @@ buildPythonPackage rec {
> [...]
>      requests
>      shamir-mnemonic
>      slip10
>      typing-extensions
>    ]
> -  ++ lib.optionals stdenv.hostPlatform.isLinux [ trezor-udev-rules ];
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [
> +    bleak

These are needed to support the new Trezor Safe 7 model. I prefer to have this functionality in nixpkgs by default.
