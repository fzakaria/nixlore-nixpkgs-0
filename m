From: "LQR471814" <LQR471814@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] canon-cups-ufr2: fix runtime crashes
Date: Sun, 13 Sep 2026 21:52:24 +0000
Message-ID: <562609.rc4001015294@nixpkgs.nixlore.dev>
In-Reply-To: <562609.rc4000707038@nixpkgs.nixlore.dev>
References: <562609@nixpkgs.nixlore.dev> <562609.rc4000707038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562609#discussion_r4001015294
X-GitHub-Login: LQR471814
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/canon-cups-ufr2/package.nix b/pkgs/by-name/ca/canon-cups-ufr2/package.nix
> @@ -101,117 +102,202 @@ let
> [...]
> +  # cnrsdrvufr2 and the proprietary helpers it starts are not all part of
> +  # the source tree we build above.  In particular, some of them use raw
> +  # execve(2) calls with FHS paths, so libredirect cannot make them work.
> +  # Put the complete driver closure in the FHS environment and provide the
> +  # paths those binaries expect there.
> +  targetPkgs =
> +    fhsPkgs:
> +    let

I had been referencing [this](https://nix.dev/guides/best-practices#with-scopes) but yeah it could just be all be `fhsPkgs.*`.
