From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: reduce // merges, optimize ++ chains across hot paths
Date: Sun, 05 Apr 2026 01:06:30 +0000
Message-ID: <506793.rc3036248102@nixpkgs.nixlore.dev>
In-Reply-To: <506793.patch.d6d58a85e1bf@nixpkgs.nixlore.dev>
References: <506793@nixpkgs.nixlore.dev> <506793.patch.d6d58a85e1bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506793#discussion_r3036248102
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -607,9 +605,23 @@ let
> [...]
> +                    else
> +                      [ ]
> +                  )
> +                  [
> +                    "build"
> +                    "host"
> +                    "target"
> +                  ]

I think I sketched out in a comment how to work through the truth table here.
