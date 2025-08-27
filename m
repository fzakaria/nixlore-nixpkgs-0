From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] aic8800: init at 1.0.7
Date: Wed, 27 Aug 2025 09:04:01 +0000
Message-ID: <437452.rc2303335773@nixpkgs.nixlore.dev>
In-Reply-To: <437452.r3158971492@nixpkgs.nixlore.dev>
References: <437452@nixpkgs.nixlore.dev> <437452.r3158971492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437452#discussion_r2303335773
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aic8800/package.nix b/pkgs/by-name/ai/aic8800/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +  CROSS_COMPILE = "";
> +in
> +stdenv.mkDerivation {
> +  pname = "${pname}";
> +  version = "${version}";
> +
> +  src = fetchurl {
> +    url = "https://linux.brostrend.com/${pname}-dkms.deb";

Avoid interpolating the `pname` attribute. Ideally, a downstream user can change the `pname` attribute using `overrideAttrs` without altering the output of the derivation in any way.
