From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mas: add updateScript
Date: Sat, 09 May 2026 12:39:11 +0000
Message-ID: <509753.rc3213153601@nixpkgs.nixlore.dev>
In-Reply-To: <509753.rc3213129240@nixpkgs.nixlore.dev>
References: <509753@nixpkgs.nixlore.dev> <509753.rc3213129240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509753#discussion_r3213153601
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mas/package.nix b/pkgs/by-name/ma/mas/package.nix
> @@ -8,31 +8,27 @@
> [...]
> +        # nix store prefetch-file https://github.com/mas-cli/mas/releases/download/v$VERSION/mas-$VERSION-$ARCH.pkg
> +        x86_64-darwin = fetchurl {
> +          url = "https://github.com/mas-cli/mas/releases/download/v${finalAttrs.version}/mas-${finalAttrs.version}-x86_64.pkg";
> +          hash = "sha256-7+iDBr4GG5bdTuAlAmMQkEkIzVgLo2+DEdravClaLtQ=";
> +        };
> +        aarch64-darwin = fetchurl {
> +          url = "https://github.com/mas-cli/mas/releases/download/v${finalAttrs.version}/mas-${finalAttrs.version}-arm64.pkg";
> +          hash = "sha256-BZ9UE8H28kjqiMNdLDUUyC9madR4rBV1mLUGyj6ol3Y=";

You might have to change the URL twice if it updates, and it also makes it harder to compare them if there is a problem.

I personally prefer the previous version as it's a bit safer imo.

I don't have a mac so I can't test this and approve this, but other than this minor comment, looks good.
