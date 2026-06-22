From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeInitrd{,NG}: fix lz4 executable path
Date: Mon, 22 Jun 2026 10:37:26 +0000
Message-ID: <534198.rc3451551003@nixpkgs.nixlore.dev>
In-Reply-To: <534198.patch.c13a446bc056@nixpkgs.nixlore.dev>
References: <534198@nixpkgs.nixlore.dev> <534198.patch.c13a446bc056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534198#discussion_r3451551003
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/initrd-compressor-meta.nix b/pkgs/build-support/kernel/initrd-compressor-meta.nix
> @@ -29,7 +34,7 @@ rec {
>      extension = ".lzma";
>    };
>    lz4 = {
> -    executable = pkgs: "${pkgs.lz4}/bin/lz4";
> +    executable = getExe'' "lz4" "lz4";

```suggestion
    executable = pkgs: pkgs.lib.getExe pkgs.lz4;
```
Plain `lib.getExe` works even on this unusual case, and I don't think the extra utility function is worth having.
