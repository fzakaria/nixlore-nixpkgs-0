From: "friedow" <friedow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/treewide: use `lib.getExe` or `lib.getExe'` when possible
Date: Wed, 30 Sep 2026 12:30:00 +0000
Message-ID: <567511.rc4144564591@nixpkgs.nixlore.dev>
In-Reply-To: <567511.patch.9f608b0e0061@nixpkgs.nixlore.dev>
References: <567511@nixpkgs.nixlore.dev> <567511.patch.9f608b0e0061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567511#discussion_r4144564591
X-GitHub-Login: friedow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/README.md b/pkgs/development/misc/resholve/README.md
> @@ -307,26 +308,26 @@ do it piecemeal:
>  
>  ```nix
>  {
> -  # --execer 'cannot:${openssl.bin}/bin/openssl can:${openssl.bin}/bin/c_rehash'
> +  # --execer 'cannot:${lib.getExe openssl} can:${lib.getExe' openssl 'c_rehash'}'

This is a nix string, we need double quotes here.

```suggestion
  # --execer 'cannot:${lib.getExe openssl} can:${lib.getExe' openssl "c_rehash"}'
```
