From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] animeko: reinit at 5.2.0
Date: Mon, 17 Nov 2025 16:15:14 +0000
Message-ID: <462560.rc2534704721@nixpkgs.nixlore.dev>
In-Reply-To: <462560.patch.c6d27a543714@nixpkgs.nixlore.dev>
References: <462560@nixpkgs.nixlore.dev> <462560.patch.c6d27a543714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462560#discussion_r2534704721
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/animeko/package.nix b/pkgs/by-name/an/animeko/package.nix
> @@ -0,0 +1,265 @@
> [...]
> +    runHook preInstall
> +
> +    cp -r app/desktop/build/compose/binaries/main-release/app/Ani $out
> +    chmod +x $out/lib/runtime/lib/jcef_helper
> +    substituteInPlace app/desktop/appResources/linux-x64/animeko.desktop \
> +      --replace-fail "icon" "animeko"
> +    install -Dm644 app/desktop/appResources/linux-x64/animeko.desktop $out/share/applications/animeko.desktop
> +    install -Dm644 app/desktop/appResources/linux-x64/icon.png $out/share/icons/hicolor/scalable/apps/animeko.png

```suggestion
    install -Dm644 app/desktop/appResources/linux-x64/icon.png $out/share/icons/hicolor/512x512/apps/animeko.png
```
