From: "kalishxern" <kalishxern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixodbcDrivers.sqlite: fix install phase
Date: Thu, 08 Oct 2026 20:33:56 +0000
Message-ID: <571224.rc4223854212@nixpkgs.nixlore.dev>
In-Reply-To: <571224.rc4223277436@nixpkgs.nixlore.dev>
References: <571224@nixpkgs.nixlore.dev> <571224.rc4223277436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571224#discussion_r4223854212
X-GitHub-Login: kalishxern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/unixODBCDrivers/default.nix b/pkgs/development/libraries/unixODBCDrivers/default.nix
> @@ -144,12 +144,21 @@
>        "--with-sqlite3=${sqlite.dev}"
>      ];
>  
> -    installTargets = [ "install-3" ];
> +    # The upstream `install-3` target can fail when the library directory does

I reverted the explicit `installPhase`. I added `enableParallelInstalling = false` and created the directory in `preInstall` as requested.
