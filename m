From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] secretlint: init at 11.0.2
Date: Sat, 16 Aug 2025 23:45:42 +0000
Message-ID: <434279.rc2280647398@nixpkgs.nixlore.dev>
In-Reply-To: <434279.patch.5d436b744c67@nixpkgs.nixlore.dev>
References: <434279@nixpkgs.nixlore.dev> <434279.patch.5d436b744c67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434279#discussion_r2280647398
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/secretlint/package.nix b/pkgs/by-name/se/secretlint/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    cp -r node_modules $out/lib/
> +    cp -r packages $out/lib/
> +    cp -r examples $out/lib/
> +    makeWrapper ${lib.getExe nodejs} $out/bin/secretlint \
> +      --inherit-argv0 \
> +      --prefix NODE_PATH : "$out/lib/node_modules" \
> +      --add-flags $out/lib/packages/secretlint/bin/secretlint.js
> +    runHook postInstall

```suggestion

    runHook postInstall
```
