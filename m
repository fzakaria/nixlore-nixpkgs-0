From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: PURL fetcher introduction
Date: Thu, 23 Oct 2025 16:52:31 +0000
Message-ID: <454333.rc2456042838@nixpkgs.nixlore.dev>
In-Reply-To: <454333.rc2455337015@nixpkgs.nixlore.dev>
References: <454333@nixpkgs.nixlore.dev> <454333.rc2455337015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454333#discussion_r2456042838
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -710,14 +712,60 @@ let
>                    cpe = makeCPE guessedParts;
>                  }
>                ) possibleCPEPartsFuns;
> +
> +          evaluateSrc =
> +            config.derivationPURLInheritance && !isMarkedBroken attrs && !hasUnsupportedPlatform attrs;

ah understood...
