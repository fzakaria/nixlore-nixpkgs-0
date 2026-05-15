From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadps4: 0.13.0 -> 0.15.0, shadps4-qtlauncher: init at 224
Date: Fri, 15 May 2026 16:10:16 +0000
Message-ID: <474696.rc3249473268@nixpkgs.nixlore.dev>
In-Reply-To: <474696.r4299591472@nixpkgs.nixlore.dev>
References: <474696@nixpkgs.nixlore.dev> <474696.r4299591472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474696#discussion_r3249473268
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadps4-qt/package.nix b/pkgs/by-name/sh/shadps4-qt/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out/{bin,share}
> +    ln -s ${lib.getExe shadps4} $out/bin
> +
> +    install -Dm644 $src/.github/shadps4.png $out/share/icons/hicolor/512x512/apps/net.shadps4.shadPS4.png
> +    install -Dm644 -t $out/share/applications $src/dist/net.shadps4.shadps4-qtlauncher.desktop
> +    install -Dm644 -t $out/share/metainfo $src/dist/net.shadps4.shadps4-qtlauncher.metainfo.xml

The upstream install script already does a lot of that. We should avoid overriding `installPhase` and just do the necessary additional steps (i.e. `substitute`s for versions) in `postInstall`.
