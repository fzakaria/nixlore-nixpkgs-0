From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crun: enable libkrun support when applicable
Date: Mon, 30 Mar 2026 07:05:49 +0000
Message-ID: <504644.rc3007942038@nixpkgs.nixlore.dev>
In-Reply-To: <504644.patch.e4937ed7c2bc@nixpkgs.nixlore.dev>
References: <504644@nixpkgs.nixlore.dev> <504644.patch.e4937ed7c2bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504644#discussion_r3007942038
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crun/package.nix b/pkgs/by-name/cr/crun/package.nix
> @@ -70,8 +74,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
> +  configureFlags = lib.optionals withLibkrun [
> +    "--with-libkrun"
>    ];
>  
> +  # crun's libkrun integration uses dlopen(), so ensure libkrun is in
> +  # the runtime library search path when invoked as `krun`.
> +  postFixup = lib.optionalString withLibkrun ''

Wrapping with `LD_LIBRARY_PATH` leaks into child processes, which is especially problematic for a container runtime that spawns other programs. The nixpkgs convention for `dlopen` deps is to patch the path directly. The actual call in `krun.c` uses `libkrun.so.1`:

```c
const char *libkrun_so = "libkrun.so.1";
// ...
kconf->handle = dlopen (libkrun_so, RTLD_NOW);
```

So this could be:

```nix
postPatch = ''
  substituteInPlace src/libcrun/handlers/krun.c \
    --replace-fail '"libkrun.so.1"' '"${libkrun}/lib/libkrun.so.1"'
'';
```

This also removes the need for `makeWrapper` in `nativeBuildInputs` and the `postFixup` block entirely.
