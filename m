From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tux-manager: init at 1.0.8
Date: Fri, 17 Apr 2026 16:48:24 +0000
Message-ID: <510611.rc3101887376@nixpkgs.nixlore.dev>
In-Reply-To: <510611.patch.cc4f6fdfec10@nixpkgs.nixlore.dev>
References: <510611@nixpkgs.nixlore.dev> <510611.patch.cc4f6fdfec10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510611#discussion_r3101887376
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tux-manager/package.nix b/pkgs/by-name/tu/tux-manager/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    cp tux-manager $out/bin/tux-manager
> +
> +    mkdir -p $out/share/icons/hicolor/scalable/apps/
> +    cp ${src}/src/tux_manager_icon.svg $out/share/icons/hicolor/scalable/apps/tux-manager.svg
> +
> +    mkdir -p $out/share/applications
> +    ln -s ${desktopItem}/share/applications/* $out/share/applications/
> +  '';

```suggestion
  configurePhase = ''
    runHook preConfigure
     
    qmake6 $src/src;
    
    runHook postConfigure
  '';
  installPhase = ''
    runHook preInstall
    
    mkdir -p $out/bin
    cp tux-manager $out/bin/tux-manager

    mkdir -p $out/share/icons/hicolor/scalable/apps/
    cp ${src}/src/tux_manager_icon.svg $out/share/icons/hicolor/scalable/apps/tux-manager.svg

    mkdir -p $out/share/applications
    ln -s ${desktopItem}/share/applications/* $out/share/applications/
    
    runHook postInstall
  '';
```
when you define a phase explicitly, you need to add the hooks back in! Before and after each phase, the pre, and post hooks are run respectively.
