From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] euro-office-documentserver: init at 9.3.7-1
Date: Sat, 11 Apr 2026 22:08:41 +0000
Message-ID: <504934.rc3068659258@nixpkgs.nixlore.dev>
In-Reply-To: <504934.patch.10b7e08b1530@nixpkgs.nixlore.dev>
References: <504934@nixpkgs.nixlore.dev> <504934.patch.10b7e08b1530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504934#discussion_r3068659258
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eu/euro-office-documentserver/package.nix b/pkgs/by-name/eu/euro-office-documentserver/package.nix
> @@ -0,0 +1,237 @@
> [...]
> +      --allfonts=$out/converter/AllFonts.js \
> +      --images=$out/images \
> +      --selection=$out/converter/font_selection.bin \
> +      --output-web=$out/fonts \
> +      --use-system=true
> +
> +    mkdir -p $out/bin
> +    cp ${x2t}/bin/x2t $out/bin

Nit: regardless,

```suggestion
    cp ${lib.getExe x2t} $out/bin
```

is an improvement
