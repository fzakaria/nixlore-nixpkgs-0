From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crossover: add x86_64-linux support (builds on #545022)
Date: Wed, 30 Sep 2026 22:52:57 +0000
Message-ID: <566996.rc4150082823@nixpkgs.nixlore.dev>
In-Reply-To: <566996.patch.6f1d70d86612@nixpkgs.nixlore.dev>
References: <566996@nixpkgs.nixlore.dev> <566996.patch.6f1d70d86612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566996#discussion_r4150082823
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crossover/package.nix b/pkgs/by-name/cr/crossover/package.nix
> @@ -1,73 +1,395 @@
> [...]
> +              cp ./opt/cxoffice/share/icons/''${size}x''${size}/crossover.png \
> +                $out/share/icons/hicolor/''${size}x''${size}/apps/crossover.png
> +            done
> +
> +            # perl launchers have no interpreter on NixOS without this; --build
> +            # (not the strictDeps default --host) because perl/pythonEnv are
> +            # nativeBuildInputs, not buildInputs.
> +            patchShebangs --build $out

This is supposed to patch for build time dependencies not runtime dependencies. See https://nixos.org/manual/nixpkgs/stable/#patch-shebangs.sh-invocation
