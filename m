From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lumen-browser: init at 0.9.9
Date: Tue, 01 Sep 2026 13:15:07 +0000
Message-ID: <558790.rc3904455508@nixpkgs.nixlore.dev>
In-Reply-To: <558790.patch.15865445448a@nixpkgs.nixlore.dev>
References: <558790@nixpkgs.nixlore.dev> <558790.patch.15865445448a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558790#discussion_r3904455508
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lumen-browser/package.nix b/pkgs/by-name/lu/lumen-browser/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  dontNpmBuild = false;
> +
> +  postInstall = ''
> +    cp -r . $out/lib/node_modules/lumen-browser/
> +
> +    mkdir -p $out/bin
> +    makeWrapper ${electron}/bin/electron $out/bin/lumen-browser \

```suggestion
    makeWrapper ${lib.getExe electron} $out/bin/lumen-browser \
```
This is a more shelf-stable way of referencing electron.
