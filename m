From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] aic8800: init at 1.0.7
Date: Wed, 27 Aug 2025 09:11:55 +0000
Message-ID: <437452.rc2303356035@nixpkgs.nixlore.dev>
In-Reply-To: <437452.r3158971492@nixpkgs.nixlore.dev>
References: <437452@nixpkgs.nixlore.dev> <437452.r3158971492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437452#discussion_r2303356035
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

Nixpkgs requires versioned, stable URLs to prevent the source from suddenly changing on us. Does brostrend.com provide download archives where we can specify the version we want to fetch?

If not, this should be fetched from the Web Archive or another mirror.
