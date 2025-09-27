From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librevna: init at 1.6.5
Date: Sat, 27 Sep 2025 14:38:08 +0000
Message-ID: <446590.rc2384191285@nixpkgs.nixlore.dev>
In-Reply-To: <446590.patch.fae658c82c74@nixpkgs.nixlore.dev>
References: <446590@nixpkgs.nixlore.dev> <446590.patch.fae658c82c74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446590#discussion_r2384191285
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librevna/package.nix b/pkgs/by-name/li/librevna/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    runHook preInstall
> +    install -Dm755 LibreVNA-GUI -t $out/bin
> +    runHook postInstall
> +  '';
> +
> +  postInstall = ''
> +    install -Dm644 ../51-vna.rules $out/etc/udev/rules.d
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    install -Dm755 LibreVNA-GUI -t $out/bin
    install -Dm644 ../51-vna.rules -t $out/etc/udev/rules.d
    install -Dm644 resources/librevna.desktop -t $out/share/applications
    install -Dm644 resources/librevna.png -t $out/share/pixmaps
    runHook postInstall
  '';
```
