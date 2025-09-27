From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librevna: init at 1.6.5
Date: Sat, 27 Sep 2025 11:36:42 +0000
Message-ID: <446590.rc2384093447@nixpkgs.nixlore.dev>
In-Reply-To: <446590.patch.fae658c82c74@nixpkgs.nixlore.dev>
References: <446590@nixpkgs.nixlore.dev> <446590.patch.fae658c82c74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446590#discussion_r2384093447
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librevna/package.nix b/pkgs/by-name/li/librevna/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    mkdir -p $out/bin
> +    cp LibreVNA-GUI $out/bin/
> +    runHook postInstall
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p $out/etc/udev/rules.d
> +    cp ../51-vna.rules $out/etc/udev/rules.d/

```suggestion
    install -Dm644 ../51-vna.rules $out/etc/udev/rules.d
```
