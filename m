From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sjmcl: init at 1.5.0
Date: Thu, 03 Dec 2026 23:53:06 +0000
Message-ID: <594593.rc4793259338@nixpkgs.nixlore.dev>
In-Reply-To: <594593.patch.636a35bdeeec@nixpkgs.nixlore.dev>
References: <594593@nixpkgs.nixlore.dev> <594593.patch.636a35bdeeec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594593#discussion_r4793259338
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sj/sjmcl-unwrapped/package.nix b/pkgs/by-name/sj/sjmcl-unwrapped/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  buildAndTestSubdir = finalAttrs.cargoRoot;
> +
> +  cargoTestFlags = [
> +    # skip doctests (doc examples are not compilable code)
> +    "--lib"
> +    "--bins"
> +    "--tests"
> +  ];

nit: `cargoCheckHook` runs `cargo test` from `src-tauri`, which only covers the root package, and the root package has no tests (`running 0 tests` for both `app_lib` and `SJMCL`). The only upstream tests are 5 unit tests in the `crates/sjmcl-types` workspace member. With `--workspace` they run and pass on x86_64-linux:

```
Running unittests src/lib.rs (.../sjmcl_types-...)
running 5 tests
test result: ok. 5 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out
```

```suggestion
  cargoTestFlags = [
    # unit tests only exist in workspace member crates
    "--workspace"
    # skip doctests (doc examples are not compilable code)
    "--lib"
    "--bins"
    "--tests"
  ];
```
