From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gkermit: init at 2.01
Date: Mon, 05 Jan 2026 04:13:06 +0000
Message-ID: <477027.rc2660236969@nixpkgs.nixlore.dev>
In-Reply-To: <477027.patch.8c669fad1e00@nixpkgs.nixlore.dev>
References: <477027@nixpkgs.nixlore.dev> <477027.patch.8c669fad1e00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477027#discussion_r2660236969
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gk/gkermit/package.nix b/pkgs/by-name/gk/gkermit/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  '';
> +
> +  buildPhase = ''
> +    ${lib.getExe buildPackages.stdenv.cc} -DPOSIX -o gwart gwart.c
> +    ./gwart gproto.w gproto.c
> +    ${lib.getExe stdenv.cc} -DPOSIX -DNEEDUNISTD -o gkermit \
> +      gproto.c gkermit.c gunixio.c gcmdline.c
> +  '';

instead of manually recreating the buildPhase to pass flags, you can just set `env.NIX_CFLAGS_COMPILE = "-DPOSIX -DNEEDUNISTD";`
