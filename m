From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pg2ods: export PostGre Tables to LibreOffice Spreadsheet
Date: Tue, 10 Nov 2026 17:56:33 +0000
Message-ID: <586069.rc4528525294@nixpkgs.nixlore.dev>
In-Reply-To: <586069.rc4528457948@nixpkgs.nixlore.dev>
References: <586069@nixpkgs.nixlore.dev> <586069.rc4528457948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586069#discussion_r4528525294
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pg/pg2ods/package.nix b/pkgs/by-name/pg/pg2ods/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    # libz.so.1). On macOS the same libraries are called
> +    # libpq.5.dylib and libz.1.dylib.
> +    postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +      substituteInPlace src/Postgres.idr \
> +        --replace-fail libpq.so.5 libpq.5.dylib
> +      substituteInPlace src/ZipWriter.idr \
> +        --replace-fail libz.so.1 libz.1.dylib
> +    '';

It's a bit cleaner if we add absolute paths here because it reduces verbiage in the package definition.
