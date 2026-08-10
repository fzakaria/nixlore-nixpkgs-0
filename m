From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `rust-jemalloc-sys`: fix soname conflict with system-wide `jemalloc`
Date: Mon, 10 Aug 2026 22:54:54 +0000
Message-ID: <550516.rc3754028764@nixpkgs.nixlore.dev>
In-Reply-To: <550516.patch.68679f3813d6@nixpkgs.nixlore.dev>
References: <550516@nixpkgs.nixlore.dev> <550516.patch.68679f3813d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550516#discussion_r3754028764
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rust-jemalloc-sys/package.nix b/pkgs/by-name/ru/rust-jemalloc-sys/package.nix
> @@ -28,6 +28,7 @@ jemalloc.overrideAttrs (oldAttrs: {
>      ];
>  
>    setupHook = writeText "setup-hook.sh" ''
> -    export JEMALLOC_OVERRIDE="@out@/lib/libjemalloc${stdenv.hostPlatform.extensions.library}"
> +    # Use PIC static to prevent soname conflict with system-wide jemalloc
> +    export JEMALLOC_OVERRIDE="@out@/lib/libjemalloc_pic.a"

```suggestion
    export JEMALLOC_OVERRIDE="@out@/lib/libjemalloc_pic${stdenv.hostPlatform.extensions.staticLibrary}"
```
