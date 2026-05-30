From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clash-verge-rev: add aarch64-darwin support
Date: Sat, 30 May 2026 19:06:09 +0000
Message-ID: <526086.rc3329173007@nixpkgs.nixlore.dev>
In-Reply-To: <526086.patch.aa9aaf57363e@nixpkgs.nixlore.dev>
References: <526086@nixpkgs.nixlore.dev> <526086.patch.aa9aaf57363e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526086#discussion_r3329173007
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge-rev/package.nix b/pkgs/by-name/cl/clash-verge-rev/package.nix
> @@ -73,19 +74,29 @@ stdenv.mkDerivation {
> [...]
> -    cp -r ${unwrapped}/share/* $out/share
> -    cp -r ${unwrapped}/bin/clash-verge $out/bin/clash-verge
> -    # This can't be symbol linked. It will find mihomo in its runtime path
> +    mkdir -p $out/bin
>      cp ${service}/bin/clash-verge-service $out/bin/clash-verge-service
>      ln -s ${mihomo}/bin/mihomo $out/bin/verge-mihomo
> +
> +    '' + lib.optionalString stdenv.isLinux ''

```suggestion
    '' + lib.optionalString stdenv.hostPlatform.isLinux ''
```

And also for the rest.
