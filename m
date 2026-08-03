From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dispatcharr: init at 0.28.2
Date: Mon, 03 Aug 2026 22:45:04 +0000
Message-ID: <548530.rc3708180167@nixpkgs.nixlore.dev>
In-Reply-To: <548530.patch.9e7704c023fe@nixpkgs.nixlore.dev>
References: <548530@nixpkgs.nixlore.dev> <548530.patch.9e7704c023fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548530#discussion_r3708180167
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dispatcharr/package.nix b/pkgs/by-name/di/dispatcharr/package.nix
> @@ -0,0 +1,193 @@
> [...]
> +      | .packages["node_modules/mpegts.js"].dependencies["webworkify-webpack"] = "2.1.5"
> +    ' "$lockfile" | ${lib.getExe' moreutils "sponge"} "$lockfile"
> +  '';
> +
> +  prePatch = ''
> +    # The npm hook uses $TMP/MEOW as a temporary cache-map path; ensure $TMP exists.
> +    export TMP=''${TMP:-$TMPDIR}
> +  '';

The package appears to build without this. In my sandbox at least `$TMP` is already set to `/build`.

Please remove
