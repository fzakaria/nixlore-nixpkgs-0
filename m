From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] polymath: init at 1.4.0.7
Date: Mon, 01 Jun 2026 17:54:50 +0000
Message-ID: <495100.rc3336134842@nixpkgs.nixlore.dev>
In-Reply-To: <495100.patch.61974a2ecaee@nixpkgs.nixlore.dev>
References: <495100@nixpkgs.nixlore.dev> <495100.patch.61974a2ecaee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495100#discussion_r3336134842
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymath/package.nix b/pkgs/by-name/po/polymath/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +    makeWrapper $out/opt/polymath/polymath $out/bin/polymath \
> +        --prefix PATH : ${
> +          lib.makeBinPath [
> +            coreutils
> +            gnugrep
> +            xprop
> +          ]
> +        }

```suggestion
        } \
        --prefix LD_LIBRARY_PATH : $out/opt/polymath/lib
```

I had issues connecting to the device without this. The bundled lib folder contains a lot of libraries it needs to connect, for example libserialport or libusb.
