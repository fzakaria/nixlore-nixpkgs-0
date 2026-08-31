From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckdb-odbc: init at 1.5.5.0
Date: Mon, 31 Aug 2026 16:40:03 +0000
Message-ID: <552148.rc3896441058@nixpkgs.nixlore.dev>
In-Reply-To: <552148.rc3896270272@nixpkgs.nixlore.dev>
References: <552148@nixpkgs.nixlore.dev> <552148.rc3896270272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552148#discussion_r3896441058
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duckdb-odbc/package.nix b/pkgs/by-name/du/duckdb-odbc/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    runHook preInstall
> +    install -Dm755 libduckdb_odbc${stdenv.hostPlatform.extensions.sharedLibrary} \
> +      -t $out/lib
> +    runHook postInstall
> +  '';
> +
> +  passthru = {
> +    fancyName = "DuckDB";

we need that for this

https://github.com/NixOS/nixpkgs/blob/6b5028ea8898f7ccec5e82ec789c2755180276dc/nixos/modules/config/unix-odbc-drivers.nix#L7
