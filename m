From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckdb-odbc: init at 1.5.5.0
Date: Mon, 31 Aug 2026 16:20:08 +0000
Message-ID: <552148.rc3896298217@nixpkgs.nixlore.dev>
In-Reply-To: <552148.patch.4efc182c096d@nixpkgs.nixlore.dev>
References: <552148@nixpkgs.nixlore.dev> <552148.patch.4efc182c096d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552148#discussion_r3896298217
X-GitHub-Login: dtomvan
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

Why isn't this `"${finalAttrs.finalPackage}/lib/libduckdb_odbc${stdenv.hostPlatform.extensions.sharedLibrary}"`? So then below you don't even need the printf statement. Or is `passthru.driver` like this by some convention I'm not aware of?
