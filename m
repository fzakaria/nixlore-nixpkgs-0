From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages: set runpath on nvidia_drv.so
Date: Fri, 04 Dec 2026 15:10:19 +0000
Message-ID: <595555.rc4801628301@nixpkgs.nixlore.dev>
In-Reply-To: <595555.patch.8661d2e9f5a3@nixpkgs.nixlore.dev>
References: <595555@nixpkgs.nixlore.dev> <595555.patch.8661d2e9f5a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595555#discussion_r4801628301
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/builder.sh b/pkgs/os-specific/linux/nvidia-x11/builder.sh
> @@ -146,7 +146,7 @@ installPhase() {
>      fi
>  
>      # All libs except GUI-only are installed now, so fixup them.
> -    for libname in $(find "$out/lib/" $(test -n "$lib32" && echo "$lib32/lib/") $(test -n "$bin" && echo "$bin/lib/") -name '*.so.*')
> +    for libname in $(find "$out/lib/" $(test -n "$lib32" && echo "$lib32/lib/") $(test -n "$bin" && echo "$bin/lib/") -name '*.so.*' -o -type f -name '*.so')

```suggestion
    for libname in $(find "$out/lib/" $(test -n "$lib32" && echo "$lib32/lib/") $(test -n "$bin" && echo "$bin/lib/") -type f -name '*.so*')
```

No need to repeat the pattern
