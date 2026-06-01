From: "onatustun" <onatustun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambuddy: init at 0.2.4.8
Date: Mon, 01 Jun 2026 12:52:25 +0000
Message-ID: <522032.rc3334250066@nixpkgs.nixlore.dev>
In-Reply-To: <522032.rc3298696477@nixpkgs.nixlore.dev>
References: <522032@nixpkgs.nixlore.dev> <522032.rc3298696477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522032#discussion_r3334250066
X-GitHub-Login: onatustun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bambuddy/package.nix b/pkgs/by-name/ba/bambuddy/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +
> +    mkdir -p $out/bin
> +
> +    makeWrapper ${lib.getExe' python "uvicorn"} $out/bin/bambuddy \
> +      --chdir "$out/lib/bambuddy" \
> +      --prefix PYTHONPATH : "$out/lib/bambuddy" \
> +      --prefix PATH : ${ffmpeg}/bin \
> +      --add-flags "backend.app.main:app"

The package does work standalone you would set the DATA_DIR and LOG_DIR to writable locations. Defaulting to /var/lib/bambuddy without a module that can configure paths and users correctly also wouldn't make sense, as the paths and users may not exist or be writable without manual configuration or assumptions.
