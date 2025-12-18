From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jan: 0.6.10 -> 0.7.5
Date: Thu, 18 Dec 2025 22:17:48 +0000
Message-ID: <472180.rc2632822179@nixpkgs.nixlore.dev>
In-Reply-To: <472180.patch.22b31cdebd92@nixpkgs.nixlore.dev>
References: <472180@nixpkgs.nixlore.dev> <472180.patch.22b31cdebd92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472180#discussion_r2632822179
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jan/package.nix b/pkgs/by-name/ja/jan/package.nix
> @@ -2,33 +2,91 @@
> [...]
> +
> +    installPhase = ''
> +      runHook preInstall
> +      mkdir -p $out/Applications/${appname}.app
> +      mkdir -p $out/bin
> +      cp -R $src/. $out/Applications/${appname}.app/
> +      if [ -x "$out/Applications/${appname}.app/Contents/MacOS/${appname}" ]; then
> +        makeWrapper "$out/Applications/${appname}.app/Contents/MacOS/${appname}" $out/bin/${pname}

```suggestion
      mkdir -p $out/Applications/${pname}.app
      mkdir -p $out/bin
      cp -R $src/. $out/Applications/${pname}.app/
      if [ -x "$out/Applications/${pname}.app/Contents/MacOS/${pname}" ]; then
        makeWrapper "$out/Applications/${pname}.app/Contents/MacOS/${pname}" $out/bin/${pname}
```
