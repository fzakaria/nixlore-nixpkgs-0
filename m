From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upki: 1.0.3 -> 1.0.4
Date: Wed, 25 Nov 2026 19:15:49 +0000
Message-ID: <593220.rc4699700662@nixpkgs.nixlore.dev>
In-Reply-To: <593220.rc4699548471@nixpkgs.nixlore.dev>
References: <593220@nixpkgs.nixlore.dev> <593220.rc4699548471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593220#discussion_r4699700662
X-GitHub-Login: cpu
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

I was lightly considering skipping the upstream test already since (at least in the current state) it's mainly syntax checking the example systemd units that the upki NixOS module isn't using.

I think I'm convinced we should skip the test instead of doing this fiddling. Later on, per your other comment, if we shipped the systemd unit ourselves then I think an end to end VM test would be more valuable than what the upstream unit test does.
