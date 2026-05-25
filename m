From: "onatustun" <onatustun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambuddy: init at 0.2.4.8
Date: Mon, 25 May 2026 16:53:20 +0000
Message-ID: <522032.rc3299215342@nixpkgs.nixlore.dev>
In-Reply-To: <522032.rc3298696477@nixpkgs.nixlore.dev>
References: <522032@nixpkgs.nixlore.dev> <522032.rc3298696477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522032#discussion_r3299215342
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

I'm not sure this belongs in the package I grepped `pkgs/` and this doesn't seem like a common convention for packages meant to be used in services. Since bambuddy is meant to be run as a service it leaves users to configure these paths in `systemd.services.bambuddy`. Setting these defaults is reasonable but more suited to an eventual NixOS module. You can test basic functionality of the package locally with `--help` or with paths present like so `DATA_DIR=/tmp/bambuddy-data LOG_DIR=/tmp/bambuddy-data/logs ./result/bin/bambuddy`.
