From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ariang-native: init at 1.3.14
Date: Mon, 21 Sep 2026 20:47:30 +0000
Message-ID: <562354.rc4066284341@nixpkgs.nixlore.dev>
In-Reply-To: <562354.patch.50beab5ec1c8@nixpkgs.nixlore.dev>
References: <562354@nixpkgs.nixlore.dev> <562354.patch.50beab5ec1c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562354#discussion_r4066284341
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/ariang-native/package.nix b/pkgs/by-name/ar/ariang-native/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    icotool -x assets/AriaNg.ico
> +    ls *.png | sort -V | while read -r file; do
> +      size=$(echo "$file" | awk -F '_' '{print $3}' | cut -d 'x' -f 1)
> +      mkdir -p "$out/share/icons/hicolor/''${size}x''${size}/apps"
> +      mv "$file" "$out/share/icons/hicolor/''${size}x''${size}/apps/${pname}.png"
> +    done
> +
> +    makeWrapper ${electron}/bin/electron $out/bin/${pname} \

```suggestion
    makeWrapper ${lib.getExe electron} $out/bin/${pname} \
```
