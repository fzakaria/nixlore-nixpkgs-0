From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckdb-odbc: init at 1.5.5.0
Date: Mon, 31 Aug 2026 16:44:15 +0000
Message-ID: <552148.rc3896472828@nixpkgs.nixlore.dev>
In-Reply-To: <552148.rc3896298217@nixpkgs.nixlore.dev>
References: <552148@nixpkgs.nixlore.dev> <552148.rc3896298217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552148#discussion_r3896472828
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duckdb-odbc/package.nix b/pkgs/by-name/du/duckdb-odbc/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    install -Dm755 libduckdb_odbc${stdenv.hostPlatform.extensions.sharedLibrary} \
> +      -t $out/lib
> +    runHook postInstall
> +  '';
> +
> +  passthru = {
> +    fancyName = "DuckDB";
> +    driver = "lib/libduckdb_odbc${stdenv.hostPlatform.extensions.sharedLibrary}";

I was following this. 

https://github.com/NixOS/nixpkgs/blob/cd8be61477ed720789ac85264a0e378fc8d13d7c/pkgs/development/libraries/unixODBCDrivers/default.nix#L36

https://github.com/NixOS/nixpkgs/blob/becbde680da9de7ed533472e158d842af5920410/nixos/modules/config/unix-odbc-drivers.nix#L9

Claude also mentioned that making it absolute would duplicate the store prefix, but I'm not quite sure how I would validate that.
