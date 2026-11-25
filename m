From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upki: 1.0.3 -> 1.0.4
Date: Wed, 25 Nov 2026 19:02:36 +0000
Message-ID: <593220.rc4699548471@nixpkgs.nixlore.dev>
In-Reply-To: <593220.patch.58474fa5b8f9@nixpkgs.nixlore.dev>
References: <593220@nixpkgs.nixlore.dev> <593220.patch.58474fa5b8f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593220#discussion_r4699548471
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upki/package.nix b/pkgs/by-name/up/upki/package.nix
> @@ -39,7 +47,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      "--package=upki-cli"
>    ];
>  
> -  nativeCheckInputs = [ cacert ];
> +  nativeCheckInputs = [ cacert ] ++ lib.optionals stdenv.hostPlatform.isLinux [ systemd ];

the top-level `systemd` package [is going away](https://discourse.nixos.org/t/psa-systemd-is-becoming-kernel-bound/80676). do we definitely need this? it looks like it's just used for some tests which test some static configuration with systemd-analyze and other cli tools, so it miiiiight be okay to skip these tests. unsure of what the best approach is, but wanted to bring it up.
