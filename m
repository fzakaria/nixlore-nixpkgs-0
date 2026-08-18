From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] R updates
Date: Tue, 18 Aug 2026 18:34:13 +0000
Message-ID: <552051.rc3806863132@nixpkgs.nixlore.dev>
In-Reply-To: <552051.patch.91d8de0e1b95@nixpkgs.nixlore.dev>
References: <552051@nixpkgs.nixlore.dev> <552051.patch.91d8de0e1b95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552051#discussion_r3806863132
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/generic-builder.nix b/pkgs/development/r-modules/generic-builder.nix
> @@ -4,38 +4,38 @@
> [...]
> -
>      enableParallelBuilding = true;
>  
> +    env = (attrs.env or { }) // {
> +      NIX_CFLAGS_COMPILE =
> +        (attrs.env.NIX_CFLAGS_COMPILE or "")
> +        + lib.optionalString stdenv.hostPlatform.isDarwin " -I${lib.getInclude stdenv.cc.libcxx}/include/c++/v1";
> +    };

```suggestion
    env = (attrs.env or { }) // (lib.optionalAttrs stdenv.hostPlatform.isDarwin {
      NIX_CFLAGS_COMPILE =
        "${attrs.env.NIX_CFLAGS_COMPILE or ""} -I${lib.getInclude stdenv.cc.libcxx}/include/c++/v1";
    });
```
