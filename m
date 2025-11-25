From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Tue, 25 Nov 2025 00:08:42 +0000
Message-ID: <442904.rc2558087446@nixpkgs.nixlore.dev>
In-Reply-To: <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev> <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#discussion_r2558087446
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/portmaster/package.nix b/pkgs/by-name/po/portmaster/package.nix
> @@ -0,0 +1,279 @@
> [...]
> +
> +        install -Dm644 assets/data/favicons/favicon-96x96.png $out/share/icons/hicolor/96x96/apps/portmaster.png
> +
> +        ln -s $out/usr/lib/portmaster/portmaster-core $out/bin/portmaster-core
> +        ln -s $out/usr/lib/portmaster/portmaster $out/bin/portmaster
> +
> +        runHook postInstall
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall

    mkdir -p $out/bin $out/usr/lib/portmaster \
      $out/share/icons/hicolor/{16x16,32x32,48x48,64x64,128x128,256x256,512x512}/apps

    install -m755 $GOPATH/bin/portmaster-core $out/usr/lib/portmaster/
    install -m755 ${portmasterDesktop}/bin/* $out/usr/lib/portmaster/portmaster

    mkdir -p $out/usr/lib/portmaster/ui/modules/portmaster
    cp -r ${portmasterUI}/* $out/usr/lib/portmaster/ui/modules/portmaster/

    echo "Creating portmaster.zip with Angular UI..."
    cd ${portmasterUI}
    zip -r $out/usr/lib/portmaster/portmaster.zip .
    cd -

    echo "Creating assets.zip..."
    cd assets
    zip -r $out/usr/lib/portmaster/assets.zip .
    cd -

    install -Dm644 assets/data/favicons/favicon-96x96.png $out/share/icons/hicolor/96x96/apps/portmaster.png

    ln -s $out/usr/lib/portmaster/portmaster-core $out/bin/portmaster-core
    ln -s $out/usr/lib/portmaster/portmaster $out/bin/portmaster

    runHook postInstall
  '';
```

Do we really need $out/usr ? Or can we replace that with $out ?
