From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.89.0 -> 1.90.0
Date: Sat, 11 Oct 2025 23:57:52 +0000
Message-ID: <451179.rc2423224114@nixpkgs.nixlore.dev>
In-Reply-To: <451179.patch.72155d28e214@nixpkgs.nixlore.dev>
References: <451179@nixpkgs.nixlore.dev> <451179.patch.72155d28e214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451179#discussion_r2423224114
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -97,8 +97,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    );
>  
> -  # Increase codegen units to introduce parallelism within the compiler.
> -  RUSTFLAGS = "-Ccodegen-units=10";
> +  RUSTFLAGS = lib.concatStringsSep " " [
> +    # Increase codegen units to introduce parallelism within the compiler.
> +    "-Ccodegen-units=10"
> +    # Upstream defaults to lld, we want to use our linker

> https://blog.rust-lang.org/2025/09/18/Rust-1.90.0/
> x86_64-unknown-linux-gnu target will now use the LLD linker

```
error: `-C link-self-contained=-linker` is unstable on the `aarch64-unknown-linux-gnu` target. The `-Z unstable-options` flag must also be passed to use it on this target
```

```
error: `-C link-self-contained=-linker` is unstable on the `x86_64-apple-darwin` target. The `-Z unstable-options` flag must also be passed to use it on this target
```

```
 error: `-C link-self-contained=-linker` is unstable on the `aarch64-apple-darwin` target. The `-Z unstable-options` flag must also be passed to use it on this target
```
