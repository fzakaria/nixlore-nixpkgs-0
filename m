From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rocksdb_10_10: init at 10.10.1
Date: Mon, 13 Jul 2026 17:09:35 +0000
Message-ID: <537105.rc3572636152@nixpkgs.nixlore.dev>
In-Reply-To: <537105.patch.8b2eb71610ea@nixpkgs.nixlore.dev>
References: <537105@nixpkgs.nixlore.dev> <537105.patch.8b2eb71610ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537105#discussion_r3572636152
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart_0_16/package.nix b/pkgs/by-name/st/stalwart_0_16/package.nix
> @@ -274,7 +268,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    '';
>  
>    passthru = {
> -    inherit rocksdb; # make used rocksdb version available (e.g., for backup scripts)
> +    inherit rocksdb_10_10; # make used rocksdb version available (e.g., for backup scripts)

```suggestion
    rocksdb = rocksdb_10_10; # make used rocksdb version available (e.g., for backup scripts)
```

I think these passthru attributes should still be named `rocksdb`, as to not introduce a breaking change there. Alternatively, introduce a top-level let binding such as `let rocksdb = rocksdb_10_10; in` in order to keep the diff clean.
