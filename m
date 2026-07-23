From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig.fetchDeps: fix zig 0.16.0 builds
Date: Thu, 23 Jul 2026 20:13:48 +0000
Message-ID: <544920.rc3641088007@nixpkgs.nixlore.dev>
In-Reply-To: <544920.rc3640560770@nixpkgs.nixlore.dev>
References: <544920@nixpkgs.nixlore.dev> <544920.rc3640560770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544920#discussion_r3641088007
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/fetcher.nix b/pkgs/development/compilers/zig/fetcher.nix
> @@ -24,6 +24,13 @@ runCommand "${name}-zig-deps"
> [...]
>      export ZIG_GLOBAL_CACHE_DIR=$(mktemp -d)
>  
> +    # create some dir in the zig cache
> +    # to work around: https://codeberg.org/ziglang/zig/issues/31964 and https://codeberg.org/ziglang/zig/issues/35264
> +    # affecting zig 0.16.0
> +    ${lib.optionalString (
> +      lib.versions.majorMinor zig.version == "0.16"
> +    ) "mkdir -p $ZIG_GLOBAL_CACHE_DIR/tmp"}

Sorry, I can't get it to work. Do you mean like this?
```nix
runCommand "${name}-zig-deps"
  {
    inherit src fetchAll;

    nativeBuildInputs = [ zig ];

    outputHashAlgo = null;
    outputHashMode = "recursive";
    outputHash = hash;
  }
  (
    ''
      export ZIG_GLOBAL_CACHE_DIR=$(mktemp -d)
    ''
    # work around: https://codeberg.org/ziglang/zig/issues/31964 and https://codeberg.org/ziglang/zig/issues/35264
    # fixes builds for zig 0.16.0
    + lib.optionalString (
      lib.versions.majorMinor zig.version == "0.16"
    ) "mkdir -p $ZIG_GLOBAL_CACHE_DIR/tmp"
    + ''
      runHook unpackPhase

      cd $sourceRoot
      zig build --fetch''${fetchAll:+=all}

      mv $ZIG_GLOBAL_CACHE_DIR/p $out
    ''
  )
```
