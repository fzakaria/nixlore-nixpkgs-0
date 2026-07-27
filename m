From: "deinferno" <deinferno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifupdown-ng: unstable-2025-09-12 -> 0.13.0, fix dependencies and check
Date: Mon, 27 Jul 2026 16:06:53 +0000
Message-ID: <536753.rc3658888444@nixpkgs.nixlore.dev>
In-Reply-To: <536753.rc3653439046@nixpkgs.nixlore.dev>
References: <536753@nixpkgs.nixlore.dev> <536753.rc3653439046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536753#discussion_r3658888444
X-GitHub-Login: deinferno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/if/ifupdown-ng/package.nix b/pkgs/by-name/if/ifupdown-ng/package.nix
> @@ -60,6 +106,15 @@ stdenv.mkDerivation {
> [...]
> +  doCheck = true;
> +
> +  nativeCheckInputs = [
> +    iproute2
> +    which
> +    atf
> +    kyua
> +  ];

Without iproute2 or which those tests won't pass:
- tests/linux/gre_test:basic_bringup
- tests/linux/gre_test:basic_teardown
- tests/linux/gre_test:flags_bringup

Last two contain test framework executables.
