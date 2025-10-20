From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onscripter: init at 20230825
Date: Mon, 20 Oct 2025 19:26:26 +0000
Message-ID: <451514.rc2445903797@nixpkgs.nixlore.dev>
In-Reply-To: <451514.patch.c49d51b8232e@nixpkgs.nixlore.dev>
References: <451514@nixpkgs.nixlore.dev> <451514.patch.c49d51b8232e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451514#discussion_r2445903797
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onscripter/package.nix b/pkgs/by-name/on/onscripter/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +        ++ lib.optionals isDarwin [
> +          "${lib.getDev freetype}/bin/freetype-config"
> +        ];
> +      in
> +      runCommand "onscripter-host-deps" { } ''
> +        mkdir -p $out/bin
> +        ln -s ${lib.escapeShellArgs commands} $out/bin
> +      ''

I think this should technically be `buildPackages.runCommand`, but it shouldn’t make a difference in practice.
