From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino-core-unwrapped: refactor, add strictDeps, structuredAttrs
Date: Thu, 04 Jun 2026 21:52:42 +0000
Message-ID: <528139.rc3359101768@nixpkgs.nixlore.dev>
In-Reply-To: <528139.patch.36e4bf6c0b3a@nixpkgs.nixlore.dev>
References: <528139@nixpkgs.nixlore.dev> <528139.patch.36e4bf6c0b3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528139#discussion_r3359101768
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arduino-core-unwrapped/package.nix b/pkgs/by-name/ar/arduino-core-unwrapped/package.nix
> @@ -39,263 +39,265 @@
> [...]
> 
> -  # So we don't accidentally mess with firmware files
> -  dontStrip = true;
> -  dontPatchELF = true;
> +        cp -r build/shared/icons $out/share/arduino
> +        mkdir -p $out/share/applications
> +        cp build/linux/dist/desktop.template $out/share/applications/arduino.desktop
> +        substituteInPlace $out/share/applications/arduino.desktop \

Why not a single substitute command instead of copy + substituteInPlace?


```suggestion
        substitute build/linux/dist/desktop.template $out/share/applications/arduino.desktop \
```
