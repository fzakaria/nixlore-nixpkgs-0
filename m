From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.islpy: 2026.1 -> 2026.2.2
Date: Sun, 04 Oct 2026 21:34:31 +0000
Message-ID: <565275.rc4179412605@nixpkgs.nixlore.dev>
In-Reply-To: <565275.rc4178313222@nixpkgs.nixlore.dev>
References: <565275@nixpkgs.nixlore.dev> <565275.rc4178313222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565275#discussion_r4179412605
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/islpy/default.nix b/pkgs/development/python-modules/islpy/default.nix
> @@ -20,16 +20,29 @@
> [...]
> +  ''
> +  # nanobind < 3.0 compat
> +  + ''
> +    substituteInPlace stubgen/stubgen.py \
> +      --replace-fail \
> +        "self.bind(" \
> +        "self.import_object("
> +  '';

Sure, done. I didn't gate the first patch is it would get invalidated in case the sources change.
