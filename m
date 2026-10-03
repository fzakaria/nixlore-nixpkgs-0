From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crossover: add x86_64-linux support (builds on #545022)
Date: Sat, 03 Oct 2026 05:03:35 +0000
Message-ID: <566996.rc4171779216@nixpkgs.nixlore.dev>
In-Reply-To: <566996.patch.6f1d70d86612@nixpkgs.nixlore.dev>
References: <566996@nixpkgs.nixlore.dev> <566996.patch.6f1d70d86612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566996#discussion_r4171779216
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crossover/package.nix b/pkgs/by-name/cr/crossover/package.nix
> @@ -1,73 +1,402 @@
> [...]
> +            mkdir -p $out/share/applications
> +            cp ${desktopItem}/share/applications/*.desktop $out/share/applications/
> +
> +            # desktopItem's Exec can't be the final $out path at eval time
> +            # (it's a separate derivation built before this one exists), so
> +            # rewrite the relative "crossover" it was built with here instead.
> +            substituteInPlace $out/share/applications/crossover.desktop \
> +              --replace-fail "Exec=crossover" "Exec=$out/bin/crossover"

I don't think you need to do that if you use the `copyDesktopItems` hook. See https://nixos.org/manual/nixpkgs/stable/#trivial-builder-makeDesktopItem-examples
