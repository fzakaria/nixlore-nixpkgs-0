From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msnap: init at 0.6.1
Date: Sat, 18 Jul 2026 21:53:56 +0000
Message-ID: <543252.rc3609262280@nixpkgs.nixlore.dev>
In-Reply-To: <543252.patch.2dd825f6652d@nixpkgs.nixlore.dev>
References: <543252@nixpkgs.nixlore.dev> <543252.patch.2dd825f6652d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543252#discussion_r3609262280
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/msnap/package.nix b/pkgs/by-name/ms/msnap/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +      SYSCONFDIR="$out/etc/xdg" \
> +      LOCALSTATEDIR="$out/var/lib" \
> +      DESTDIR=""
> +    substituteInPlace "$out/bin/msnap" \
> +      --replace-fail '#!/usr/bin/env bash' '#!${bashNonInteractive}/bin/bash'
> +    runHook postInstall
> +  '';
> +

```suggestion
```
Because we have `makeFlags` set to do all the custom stuff done here, we don't need this anymore (`DESTDIR` also defaults to being blank).
