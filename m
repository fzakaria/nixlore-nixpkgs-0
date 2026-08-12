From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libtasn1: enable strictDeps, enable structuredAttrs, modernize
Date: Wed, 12 Aug 2026 17:55:40 +0000
Message-ID: <551847.rc3768963170@nixpkgs.nixlore.dev>
In-Reply-To: <551847.patch.65e0685245cc@nixpkgs.nixlore.dev>
References: <551847@nixpkgs.nixlore.dev> <551847.patch.65e0685245cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551847#discussion_r3768963170
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtasn1/package.nix b/pkgs/by-name/li/libtasn1/package.nix
> @@ -32,6 +32,8 @@ stdenv.mkDerivation (finalAttrs: {
>      perl
>    ];
>  
> +  strictDeps = true;
> +
>    doCheck = true;
>    preCheck =
>      if stdenv.hostPlatform.isDarwin then "export DYLD_LIBRARY_PATH=`pwd`/lib/.libs" else null;

```suggestion
  preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
    export DYLD_LIBRARY_PATH=`pwd`/lib/.libs
  '';
```
