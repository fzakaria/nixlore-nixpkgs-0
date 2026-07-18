From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latexml-oxide: init at 0.7.6
Date: Sat, 18 Jul 2026 20:23:52 +0000
Message-ID: <543239.rc3609130119@nixpkgs.nixlore.dev>
In-Reply-To: <543239.patch.c0aa3eaf3959@nixpkgs.nixlore.dev>
References: <543239@nixpkgs.nixlore.dev> <543239.patch.c0aa3eaf3959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543239#discussion_r3609130119
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/latexml-oxide/package.nix b/pkgs/by-name/la/latexml-oxide/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    libxml2
> +    libxslt
> +  ];
> +
> +  # use kpsewhich in PATH instead of linking to libkpathsea, which Nixpkgs does not provide
> +  env.KPATHSEA_SKIP_TOOLCHAIN_CHECK = 1;
> +  # requires #![feature(thread_local)]
> +  env.RUSTC_BOOTSTRAP = 1;

```suggestion
  env.RUSTC_BOOTSTRAP = 1;
  # required for bindgen
  env.LIBCLANG_PATH = "${lib.getLib libclang}/lib";
```
I got
```
 Unable to find libclang: "couldn't find any valid shared libraries matching: ['libclang.so', 'libclang-*.so', 'libclang.so.*', 'libclang-*.so.*'], set the `LIBCLANG_PATH` environment variable to a path where one of these files can be found (invalid: [])"
```
and it looks like some other Rust packages that use bindgen do the same thing (see [`pkgs.moxnotify`](https://github.com/NixOS/nixpkgs/blob/293d6abedf0478e681a4dfcfcb35b30fc796a32f/pkgs/by-name/mo/moxnotify/package.nix#L57)).

Edit: Sorry, I just remembered that the `lib.getLib *package*` pattern is preferred to `*package*.lib`.
