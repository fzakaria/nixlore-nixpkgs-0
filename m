From: "aaravrav" <aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fantasy-map-generator: init at 1.154.0
Date: Fri, 18 Sep 2026 09:50:48 +0000
Message-ID: <561835.rc4045663227@nixpkgs.nixlore.dev>
In-Reply-To: <561835.patch.bfe226d1ba1d@nixpkgs.nixlore.dev>
References: <561835@nixpkgs.nixlore.dev> <561835.patch.bfe226d1ba1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561835#discussion_r4045663227
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fantasy-map-generator/package.nix b/pkgs/by-name/fa/fantasy-map-generator/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +    cp -r dist-electron $out/share/fantasy-map-generator/
> +    cp package.json $out/share/fantasy-map-generator/
> +
> +    install -Dm644 build/icon.png \
> +      $out/share/icons/hicolor/512x512/apps/fantasy-map-generator.png
> +
> +    makeWrapper ${lib.getExe electron_43} $out/bin/fantasy-map-generator \
> +      --add-flags $out/share/fantasy-map-generator \

```suggestion
      --add-flags "--class=fantasy-map-generator" \
      --add-flags $out/share/fantasy-map-generator \
```
Change WM_CLASS from electron to fantasy-map-generator
