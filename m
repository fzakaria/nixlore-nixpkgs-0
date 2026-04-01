From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Wed, 01 Apr 2026 06:35:19 +0000
Message-ID: <497465.rc3020093555@nixpkgs.nixlore.dev>
In-Reply-To: <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev> <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#discussion_r3020093555
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -0,0 +1,251 @@
> [...]
> +
> +      install -Dm444 assets/prod/black-universal-1024.png \
> +        $out/libexec/t3code/apps/desktop/prod-resources/icon.png
> +
> +      find $out/libexec/t3code -xtype l -delete
> +
> +      makeWrapper ${lib.getExe nodejs} $out/bin/t3code \
> +        --add-flags "$out/libexec/t3code/apps/server/dist/index.mjs"

```suggestion
        --add-flags "$out"/libexec/t3code/apps/server/dist/index.mjs
```

Quoting variable expansions is a good practice, but you have to be careful with that.  If you quote the whole string, it defeats the purpose of quoting in the first place, because bash would then try to interpret anything after `$` until the closing `"` as the variable name.  I see a lot of this kind of pattern in this file.  Could you please fix them?
