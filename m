From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slinktool: init at 4.5.0
Date: Tue, 03 Feb 2026 09:34:58 +0000
Message-ID: <476795.rc2758138208@nixpkgs.nixlore.dev>
In-Reply-To: <476795.patch.262fd5ca58e7@nixpkgs.nixlore.dev>
References: <476795@nixpkgs.nixlore.dev> <476795.patch.262fd5ca58e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476795#discussion_r2758138208
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slinktool/package.nix b/pkgs/by-name/sl/slinktool/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  # slinktool uses K&R-style function pointers in some places; fails with modern GCC
> +  env.NIX_CFLAGS_COMPILE = "-std=gnu89";
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -D slinktool $out/bin/${finalAttrs.meta.mainProgram}

```suggestion
    install -D slinktool $out/bin/slinktool
```
(nitpick) I think it's preffered to not use the meta attributes there and instead hardcode the values.
