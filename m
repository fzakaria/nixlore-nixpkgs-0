From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtualgamepad-pc: init at 0.4.1
Date: Thu, 01 Jan 2026 03:32:16 +0000
Message-ID: <473749.rc2656064698@nixpkgs.nixlore.dev>
In-Reply-To: <473749.patch.cab00655696e@nixpkgs.nixlore.dev>
References: <473749@nixpkgs.nixlore.dev> <473749.patch.cab00655696e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473749#discussion_r2656064698
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/virtualgamepad-pc/package.nix b/pkgs/by-name/vi/virtualgamepad-pc/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin $out/share/applications $out/share/icons
> +    cp VGamepadPC $out/bin
> +    cp $src/res/VGamepadPC.desktop $out/share/applications
> +    cp $src/res/logos/SquareIcon.png $out/share/icons/VGamepadPC.png

```suggestion
    install -Dm555 VGamepadPC -t $out/bin
    install -Dm444 res/VGamepadPC.desktop -t $out/share/applications
    install -Dm444 res/logos/SquareIcon.png $out/share/icons/hicolor/256x256/icons/VGamepadPC.png
```
