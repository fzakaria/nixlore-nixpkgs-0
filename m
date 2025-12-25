From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.Gtk2: fix build with gcc15
Date: Thu, 25 Dec 2025 10:03:15 +0000
Message-ID: <474043.rc2646820380@nixpkgs.nixlore.dev>
In-Reply-To: <474043.patch.422e35fb81c2@nixpkgs.nixlore.dev>
References: <474043@nixpkgs.nixlore.dev> <474043.patch.422e35fb81c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474043#discussion_r2646820380
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -15282,6 +15282,9 @@ with self;
>        url = "mirror://cpan/authors/id/X/XA/XAOC/Gtk2-1.24993.tar.gz";
>        hash = "sha256-ScRDdDsu7+EadoACck9/akxI78lP8806VZ+357aTyWc=";
>      };
> +
> +    env.NIX_CFLAGS_COMPILE ="-std=gnu17";

```suggestion
    env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isGNU "-std=gnu17";
```

This will break clang somehow (or `optionalAttrs` may be better)?
