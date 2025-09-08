From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nushellPlugins.*: automatically patch dependencies to support current nushell version
Date: Mon, 08 Sep 2025 12:16:34 +0000
Message-ID: <441173.rc2330064945@nixpkgs.nixlore.dev>
In-Reply-To: <441173.patch.16e2b5296cca@nixpkgs.nixlore.dev>
References: <441173@nixpkgs.nixlore.dev> <441173.patch.16e2b5296cca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441173#discussion_r2330064945
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/default.nix b/pkgs/shells/nushell/plugins/default.nix
> @@ -22,25 +24,154 @@ lib.makeScope newScope (
> [...]
> +                  if is_compatible nu-plugin "${nushellVersion}"; then
> +                    echo "nu-plugin is compatible, no patching needed"
> +                  else
> +                    patch_crate_version nu-plugin "${nushellVersion}"
> +                    patch_crate_version nu-protocol "${nushellVersion}"
> +                    cp ${final.cargoDeps}/Cargo.lock ./Cargo.lock
> +                  fi
> +                '';

This seems unnecessarily duplicate. Can't you just extract it into a single variable (so it does the same twice), and do this (would probably work best if you also used `cargo-edit` like I suggested above):
```suggestion
                  inherit postPatch;
                });

                inherit postPatch;
```
