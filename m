From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vortex: init at 2.4.0
Date: Wed, 29 Jul 2026 00:27:07 +0000
Message-ID: <491344.rc3670102403@nixpkgs.nixlore.dev>
In-Reply-To: <491344.patch.9b8eb7a6e6d4@nixpkgs.nixlore.dev>
References: <491344@nixpkgs.nixlore.dev> <491344.patch.9b8eb7a6e6d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491344#discussion_r3670102403
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vortex/package.nix b/pkgs/by-name/vo/vortex/package.nix
> @@ -0,0 +1,434 @@
> [...]
> +      --set VORTEX_PROTON_WRAPPER ${lib.getExe steam-run-free} \
> +      --inherit-argv0
> +
> +    makeWrapper "$out/bin/vortex" "$out/bin/vortex-nxm" \
> +      --add-flags --download
> +
> +    install -Dm644 assets/images/vortex.png \
> +      "$out/share/icons/hicolor/256x256/apps/vortex.png"

I believe we can use `icotool` from `pkgs.icoutils` to extract other icon sizes from their [`assets/images/vortex.ico`](https://github.com/Nexus-Mods/Vortex/blob/v2.4.0/assets/images/vortex.ico).
