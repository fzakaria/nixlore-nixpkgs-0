From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noctalia-shell: init at 3.7.5
Date: Mon, 22 Dec 2025 09:26:59 +0000
Message-ID: <470084.rc2639233300@nixpkgs.nixlore.dev>
In-Reply-To: <470084.patch.91aa5543661e@nixpkgs.nixlore.dev>
References: <470084@nixpkgs.nixlore.dev> <470084.patch.91aa5543661e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470084#discussion_r2639233300
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noctalia-shell/package.nix b/pkgs/by-name/no/noctalia-shell/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +
> +    cp -R \
> +      Assets Bin Commons CREDITS.md Helpers Modules Services Shaders Widgets shell.qml \
> +      $out/share/noctalia-shell
> +
> +    rm -R $out/share/noctalia-shell/Assets/Screenshots
> +    rm -R $out/share/noctalia-shell/Bin/dev
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
  
    mkdir -p $out/share/noctalia-shell $out/bin
    ln -s ${quickshell}/bin/qs $out/bin/noctalia-shell

    cp -R \
      Assets Bin Commons CREDITS.md Helpers Modules Services Shaders Widgets shell.qml \
      $out/share/noctalia-shell

    rm -R $out/share/noctalia-shell/Assets/Screenshots
    rm -R $out/share/noctalia-shell/Bin/dev
    
    runHook postInstall
  '';
```
