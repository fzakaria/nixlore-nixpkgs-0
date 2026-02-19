From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deezer-desktop: init at 7.1.100
Date: Thu, 19 Feb 2026 22:09:03 +0000
Message-ID: <488329.rc2830397230@nixpkgs.nixlore.dev>
In-Reply-To: <488329@nixpkgs.nixlore.dev>
References: <488329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488329#discussion_r2830397230
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deezer/package.nix b/pkgs/by-name/de/deezer/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +
> +  dontBuild = true;
> +  installPhase = ''
> +    runHook preInstall
> +    install -d $out/bin $out/opt $out/share $out/share/applications $out/share/icons/hicolor/scalable/apps
> +
> +    sed -i 's/run\.sh/deezer/g' deezer-desktop-${version}-${archDir}/resources/dev.aunetx.deezer.desktop
> +    sed -i 's/dev.aunetx.deezer/deezer/g' deezer-desktop-${version}-${archDir}/resources/dev.aunetx.deezer.desktop

Should we use substituteInPlace here, too?
