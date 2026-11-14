From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixdatifier, nixdatifier-cli: init at 2.2.0
Date: Sat, 14 Nov 2026 01:16:34 +0000
Message-ID: <574161.rc4570503908@nixpkgs.nixlore.dev>
In-Reply-To: <574161.patch.3398c5c9f51d@nixpkgs.nixlore.dev>
References: <574161@nixpkgs.nixlore.dev> <574161.patch.3398c5c9f51d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574161#discussion_r4570503908
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixdatifier-cli/package.nix b/pkgs/by-name/ni/nixdatifier-cli/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +    runHook preInstall
> +    dest="$out/share/nixdatifier/package"
> +    mkdir -p "$dest/contents" "$out/bin"
> +    cp metadata.json icon-emblem.png icon-emblem.svg "$dest/"
> +    install -Dm644 icon-emblem.svg "$out/share/icons/hicolor/scalable/apps/nixdatifier.svg"
> +    cp -r contents/tools contents/code contents/icons "$dest/contents/"
> +    for shell in bash zsh fish; do
> +      ${lib.getExe bash} contents/tools/sh/nixdatifier completion $shell > nixdatifier.$shell

```suggestion
      bash contents/tools/sh/nixdatifier completion $shell > nixdatifier.$shell
```
that should be in nativeBuildInputs, but bash should already be there
