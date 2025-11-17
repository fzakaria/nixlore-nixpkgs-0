From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby: re-enable yjit, and fix, on cross
Date: Mon, 17 Nov 2025 16:53:26 +0000
Message-ID: <461684.rc2534836363@nixpkgs.nixlore.dev>
In-Reply-To: <461684.rc2531765081@nixpkgs.nixlore.dev>
References: <461684@nixpkgs.nixlore.dev> <461684.rc2531765081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461684#discussion_r2534836363
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
> @@ -181,6 +174,13 @@ let
>            ];
>            propagatedBuildInputs = op jemallocSupport jemalloc;
>  
> +          env = lib.optionalAttrs (stdenv.hostPlatform != stdenv.buildPlatform && yjitSupport) {

Not in this case, it's the removal of `cargo` from the inputs that changes the `ruby` derivation.

The `env` input attribute in `mkDerivation` is special-cased and when it's an empty set, it has no effect.

```
nix-repl> stdenv.mkDerivation { name = "foo"; }                                             
«derivation /nix/store/w0ps5bzjcc5x3xcv8b327jfzmd5k5nsp-foo.drv»

nix-repl> stdenv.mkDerivation { name = "foo"; env = lib.optionalAttrs false { x = "x"; }; }
«derivation /nix/store/w0ps5bzjcc5x3xcv8b327jfzmd5k5nsp-foo.drv»

nix-repl> stdenv.mkDerivation { name = "foo"; env = lib.optionalAttrs true { x = "x"; }; }  
«derivation /nix/store/216b6l77hb1n2s6n6n7asfdj4b49qcg4-foo.drv»
```

I'll split that (cargo) change out if ruby cross-compiles fine without that change.
