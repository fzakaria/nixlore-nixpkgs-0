From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raindrop: init at 5.7.9
Date: Sun, 02 Aug 2026 12:25:55 +0000
Message-ID: <548272.rc3698998200@nixpkgs.nixlore.dev>
In-Reply-To: <548272.patch.1b67d588c432@nixpkgs.nixlore.dev>
References: <548272@nixpkgs.nixlore.dev> <548272.patch.1b67d588c432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548272#discussion_r3698998200
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raindrop/package.nix b/pkgs/by-name/ra/raindrop/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +
> +    for size in 16 32 48 64 128 256 512; do
> +      install -Dm 644 "build/linux/''${size}x''${size}.png" \
> +        "$out/share/icons/hicolor/''${size}x''${size}/apps/${pname}.png"
> +    done
> +
> +    makeWrapper ${lib.getExe electron} $out/bin/${pname} \
> +      --add-flags $out/share/${pname}/app.asar \

```suggestion
      --add-flags $out/share/raindrop/app.asar \
```
