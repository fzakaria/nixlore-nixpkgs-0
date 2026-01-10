From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: switch builder to use extendMkDerivation pattern
Date: Sat, 10 Jan 2026 15:00:57 +0000
Message-ID: <478575.rc2678736279@nixpkgs.nixlore.dev>
In-Reply-To: <478575.patch.a6276debdd09@nixpkgs.nixlore.dev>
References: <478575@nixpkgs.nixlore.dev> <478575.patch.a6276debdd09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478575#discussion_r2678736279
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/builder/linux.nix b/pkgs/applications/editors/jetbrains/builder/linux.nix
> @@ -18,163 +18,176 @@
> [...]
> +      installPhase = ''
> +        runHook preInstall
> +
> +        mkdir -p $out/{bin,$pname,share/pixmaps,share/icons/hicolor/scalable/apps}
> +        cp -a . $out/$pname
> +        [[ -f $out/$pname/bin/${loName}.png ]] && ln -s $out/$pname/bin/${loName}.png $out/share/pixmaps/${finalAttrs.pname}.png
> +        [[ -f $out/$pname/bin/${loName}.svg ]] && ln -s $out/$pname/bin/${loName}.svg $out/share/pixmaps/${finalAttrs.pname}.svg \
> +          && ln -s $out/$pname/bin/${loName}.svg $out/share/icons/hicolor/scalable/apps/${finalAttrs.pname}.svg

I'm not convinced these should use the _final_ `pname`. This is a fixed filepath  that shouldn't react to `pname` being overridden by end-users.
