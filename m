From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spork: init at 1.3.0
Date: Thu, 10 Dec 2026 18:14:40 +0000
Message-ID: <600433.rc4876997359@nixpkgs.nixlore.dev>
In-Reply-To: <600433.rc4876937720@nixpkgs.nixlore.dev>
References: <600433@nixpkgs.nixlore.dev> <600433.rc4876937720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600433#discussion_r4876997359
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spork/package.nix b/pkgs/by-name/sp/spork/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +    janet --install .
> +
> +    for f in $JANET_PATH/bin/*; do
> +      ln -s $f $out/bin/
> +    done
> +
> +    if [[ -d $JANET_PATH/man ]]; then

Why not just:

```
mkdir -p "$out/share"
ln -s $JANET_PATH/man $out/share/man
```

Also is it important that the JANET PATH has the manpage? Then we could just do move instead.

Tbh I'm not familiar with janet
