From: "Xophmeister" <Xophmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Improve chicken and egg cross compilation
Date: Fri, 09 Oct 2026 20:59:28 +0000
Message-ID: <571984.rc4234505452@nixpkgs.nixlore.dev>
In-Reply-To: <571984.patch.fc6fcb09e782@nixpkgs.nixlore.dev>
References: <571984@nixpkgs.nixlore.dev> <571984.patch.fc6fcb09e782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571984#discussion_r4234505452
X-GitHub-Login: Xophmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/5/overrides.nix b/pkgs/development/compilers/chicken/5/overrides.nix
> @@ -121,10 +151,15 @@ in
>    leveldb = addToBuildInputs pkgs.leveldb;
>    libyaml = old: {
>      env.NIX_CFLAGS_COMPILE = "-Wno-error=format-security";
> +    # The bindings pass pointers for the va_list arguments of libfyaml, which
> +    # only works where va_list is one, unlike on ARM outside of Darwin.
> +    meta = old.meta // {
> +      broken = stdenv.hostPlatform.isAarch && !stdenv.hostPlatform.isDarwin;
> +    };

TIL: aarch64 Linux takes a struct rather than a pointer for the variadic list. This is another thing worth having build evidence to confirm, imo.
