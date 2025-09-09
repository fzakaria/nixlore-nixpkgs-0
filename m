From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nushellPlugins.*: automatically patch dependencies to support current nushell version
Date: Tue, 09 Sep 2025 15:45:16 +0000
Message-ID: <441173.rc2334069859@nixpkgs.nixlore.dev>
In-Reply-To: <441173.patch.16e2b5296cca@nixpkgs.nixlore.dev>
References: <441173@nixpkgs.nixlore.dev> <441173.patch.16e2b5296cca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441173#discussion_r2334069859
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/default.nix b/pkgs/shells/nushell/plugins/default.nix
> @@ -15,14 +20,77 @@ lib.makeScope newScope (
> [...]
> +                    cp $vendorStaging/Cargo.toml $out/Cargo.toml || true
> +                  '';
> +                });
> +
> +            postPatch = ''
> +              cp ${final.cargoDeps}/Cargo.lock ./Cargo.lock
> +              cp ${final.cargoDeps}/Cargo.toml ./Cargo.toml || true
> +            '';

Why would we have to conditionally copy cargo.toml? In this case it may silently continue after failing to copy Cargo.toml (however that may happen)
