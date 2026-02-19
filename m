From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadps4: 0.13.0 -> 0.15.0, shadps4-qtlauncher: init at 224
Date: Thu, 19 Feb 2026 22:11:13 +0000
Message-ID: <474696.rc2830404416@nixpkgs.nixlore.dev>
In-Reply-To: <474696.patch.9e945edf7f10@nixpkgs.nixlore.dev>
References: <474696@nixpkgs.nixlore.dev> <474696.patch.9e945edf7f10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474696#discussion_r2830404416
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
> @@ -1,185 +1,130 @@
> [...]
> +        runHook preInstall
> +
> +        mkdir -p $out/bin
> +        ln -s ${shadps4}/bin/shadps4 $out/bin
> +
> +        install -Dm644 $src/.github/shadps4.png $out/share/icons/hicolor/512x512/apps/net.shadps4.shadPS4.png
> +        install -Dm644 -t $out/share/applications $src/dist/net.shadps4.shadps4-qtlauncher.desktop
> +        install -Dm644 -t $out/share/metainfo $src/dist/net.shadps4.shadps4-qtlauncher.metainfo.xml

```suggestion
        install -Dm644 .github/shadps4.png $out/share/icons/hicolor/512x512/apps/net.shadps4.shadPS4.png
        install -Dm644 -t $out/share/applications dist/net.shadps4.shadps4-qtlauncher.desktop
        install -Dm644 -t $out/share/metainfo dist/net.shadps4.shadps4-qtlauncher.metainfo.xml
```
