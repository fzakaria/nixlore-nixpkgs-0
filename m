From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxer-canary-bin: init at 2026.1113.44516
Date: Tue, 20 Oct 2026 13:22:12 +0000
Message-ID: <552820.rc4325427880@nixpkgs.nixlore.dev>
In-Reply-To: <552820.r5585554586@nixpkgs.nixlore.dev>
References: <552820@nixpkgs.nixlore.dev> <552820.r5585554586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552820#discussion_r4325427880
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluxer-canary/package.nix b/pkgs/by-name/fl/fluxer-canary/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  '';
> +
> +  extraInstallCommands = ''
> +    install -Dm444 ${appimageContents}/${pname}.desktop -t $out/share/applications
> +    substituteInPlace $out/share/applications/${pname}.desktop \
> +      --replace-fail 'Exec=AppRun' 'Exec=${pname}'
> +
> +    cp -r ${appimageContents}/usr/share/icons $out/share/

Upstream only ships a 1024x1024 icon, which hicolor does not list, so (at least some) app launchers don't find it

```suggestion
    for size in 16 24 32 48 64 128 256 512; do
      mkdir -p $out/share/icons/hicolor/''${size}x''${size}/apps
      ${lib.getExe imagemagick} ${appimageContents}/usr/share/icons/hicolor/1024x1024/apps/${pname}.png \
        -resize ''${size}x''${size} $out/share/icons/hicolor/''${size}x''${size}/apps/${pname}.png
    done
```
