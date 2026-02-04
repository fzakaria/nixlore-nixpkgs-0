From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore-evolution: init at 3.7.0
Date: Wed, 04 Feb 2026 05:23:51 +0000
Message-ID: <478650.rc2762262448@nixpkgs.nixlore.dev>
In-Reply-To: <478650.rc2762260138@nixpkgs.nixlore.dev>
References: <478650@nixpkgs.nixlore.dev> <478650.rc2762260138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478650#discussion_r2762262448
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/musescore-evolution/package.nix b/pkgs/by-name/mu/musescore-evolution/package.nix
> @@ -0,0 +1,217 @@
> [...]
> +  # On Linux, let CMake + wrapQtAppsHook install/wrap "mscore", then rename it
> +  # and adjust the .desktop file so it doesn't clash with the main musescore package.
> +  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    mv "$out/bin/mscore" "$out/bin/mscore-evo"
> +
> +    # 2) Fix desktop entry to point to mscore-evo and avoid ID clash
> +    desktop="$out/share/applications/mscore.desktop"
> +    substitute "$desktop" "$out/share/applications/mscore-evo.desktop" \

❯ ls result/share/applications 
mscore.desktop  mscore-evo.desktop
