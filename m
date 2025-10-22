From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.beancount: disable broken encryption tests on Darwin
Date: Wed, 22 Oct 2025 00:30:53 +0000
Message-ID: <454388.rc2450041647@nixpkgs.nixlore.dev>
In-Reply-To: <454388.rc2450009635@nixpkgs.nixlore.dev>
References: <454388@nixpkgs.nixlore.dev> <454388.rc2450009635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454388#discussion_r2450041647
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/atproto/default.nix b/pkgs/development/python-modules/atproto/default.nix
> @@ -39,6 +38,12 @@ buildPythonPackage rec {
>      hash = "sha256-T1Jdg62fSV+5qC486Agsuk6qrDhGSNHq75uvOyvOwpA=";
>    };
> 
> +  # Loosen the restriction on the cryptography library
> +  postPatch = ''
> +    substituteAllInPlace pyproject.toml \
> +      --replace-fail ">=41.0.7,<46" ">=41.0.7,<47"

No, I was able to remove it. However, I accidentally stacked PRs, so see #454387 for `atproto`.
