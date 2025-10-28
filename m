From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trezor: 0.13.10 -> 0.20.0
Date: Tue, 28 Oct 2025 14:42:37 +0000
Message-ID: <455630.rc2469852632@nixpkgs.nixlore.dev>
In-Reply-To: <455630.rc2469632366@nixpkgs.nixlore.dev>
References: <455630@nixpkgs.nixlore.dev> <455630.rc2469632366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455630#discussion_r2469852632
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trezor/default.nix b/pkgs/development/python-modules/trezor/default.nix
> @@ -39,12 +46,29 @@ buildPythonPackage rec {
> [...]
>      shamir-mnemonic
>      slip10
>      typing-extensions
> -  ]
> -  ++ lib.optionals stdenv.hostPlatform.isLinux [ trezor-udev-rules ];
> +  ];
> +
> +  optional-dependencies.ble = [ bleak ];

applied in 82ce2223ea4054847637098d479488a7029279b8
