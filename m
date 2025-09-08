From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nushellPlugins.*: automatically patch dependencies to support current nushell version
Date: Mon, 08 Sep 2025 11:43:16 +0000
Message-ID: <441173.rc2329991595@nixpkgs.nixlore.dev>
In-Reply-To: <441173.patch.16e2b5296cca@nixpkgs.nixlore.dev>
References: <441173@nixpkgs.nixlore.dev> <441173.patch.16e2b5296cca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441173#discussion_r2329991595
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/default.nix b/pkgs/shells/nushell/plugins/default.nix
> @@ -22,25 +24,154 @@ lib.makeScope newScope (
> [...]
> +
> +                    is_semvers_compatible "$locked" "$want"
> +                    case $? in
> +                      0) return 0 ;;
> +                      1) return 1 ;;
> +                      *) return 0 ;;
> +                    esac
> +                  }

You should probably use something that already exists, like [semver-tool](https://search.nixos.org/packages?channel=unstable&show=semver-tool)
