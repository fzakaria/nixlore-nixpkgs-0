From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdm: use systemd-userdbd
Date: Wed, 13 May 2026 16:43:42 +0000
Message-ID: <519148.rc3235984707@nixpkgs.nixlore.dev>
In-Reply-To: <519148.patch.2c869daef1e3@nixpkgs.nixlore.dev>
References: <519148@nixpkgs.nixlore.dev> <519148.patch.2c869daef1e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519148#discussion_r3235984707
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -2554,7 +2554,18 @@ in
> [...]
> +                nativeBuildInputs = [ pkgs.makeBinaryWrapper ];
> +              }
> +              ''
> +                makeWrapper ${package}/bin/unix_chkpwd $out \
> +                  --prefix LD_LIBRARY_PATH : ${config.system.nssModules.path}
> +              ''
> +          else
> +            "${package}/bin/unix_chkpwd";

The `LD_LIBRARY_PATH` here makes me a little nervous and I wonder if this can’t be done in a better way. cc @Majiir @LordGrimmauld
