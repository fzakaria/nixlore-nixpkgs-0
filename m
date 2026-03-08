From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Sun, 08 Mar 2026 09:16:02 +0000
Message-ID: <497465.rc2901583405@nixpkgs.nixlore.dev>
In-Reply-To: <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev> <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#discussion_r2901583405
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -0,0 +1,195 @@
> [...]
> +    mkdir -p $out/libexec/t3code/apps/{desktop,server}
> +    cp -R --no-preserve=mode node_modules $out/libexec/t3code/
> +    cp -R --no-preserve=mode apps/server/{node_modules,dist} $out/libexec/t3code/apps/server/
> +    cp -R --no-preserve=mode apps/desktop/{node_modules,dist-electron} $out/libexec/t3code/apps/desktop/
> +
> +    find $out/libexec/t3code -xtype l -delete
> +
> +    makeWrapper ${lib.getExe nodejs} $out/bin/t3code \

```suggestion
    makeWrapper ${lib.getExe nodejs} $out/bin/${finalAttrs.meta.mainProgram} \
```

Nitpick.  This way the user can override the main program executable name.
