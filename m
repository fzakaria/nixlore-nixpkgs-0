From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nushellPlugins.*: automatically patch dependencies to support current nushell version
Date: Tue, 09 Sep 2025 15:59:48 +0000
Message-ID: <441173.rc2334107028@nixpkgs.nixlore.dev>
In-Reply-To: <441173.patch.16e2b5296cca@nixpkgs.nixlore.dev>
References: <441173@nixpkgs.nixlore.dev> <441173.patch.16e2b5296cca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441173#discussion_r2334107028
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/default.nix b/pkgs/shells/nushell/plugins/default.nix
> @@ -15,14 +20,77 @@ lib.makeScope newScope (
> [...]
> +                      *) return 0 ;;
> +                    esac
> +                  }
> +
> +                  if is_compatible nu-plugin "${nushell.version}"; then
> +                    echo "nu-plugin is compatible, no patching needed"
> +                  else
> +                    cargo upgrade -p nu-plugin@${nushell.version} -p nu-protocol@${nushell.version}

You might be able to pin the exact version with an `=`-sign before the version. https://docs.rs/semver/latest/semver/enum.Op.html

Also, if you want to debug the reproducibility of this, you can probably use `-v` and `CARGO_LOG=upgrade=trace` to figure out what cargo commands it's calling under the hood and what versions it's selecting. `cargo` itself isn't that deterministic in and of itself though...
