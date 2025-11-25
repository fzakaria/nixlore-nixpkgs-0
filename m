From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musl: fetch stdio patch to fix systemd procfs interactions
Date: Tue, 25 Nov 2025 11:14:49 +0000
Message-ID: <464534.rc2559597226@nixpkgs.nixlore.dev>
In-Reply-To: <464534.rc2559543227@nixpkgs.nixlore.dev>
References: <464534@nixpkgs.nixlore.dev> <464534.rc2559543227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464534#discussion_r2559597226
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/musl/package.nix b/pkgs/by-name/mu/musl/package.nix
> @@ -94,6 +94,13 @@ stdenv.mkDerivation rec {
>        url = "https://www.openwall.com/lists/musl/2025/02/13/1/2";
>        hash = "sha256-BiD87k6KTlLr4ep14rUdIZfr2iQkicBYaSTq+p6WBqE=";
>      })
> +    (fetchurl {
> +      # required for systemd user namespacing and oomd to work correctly on musl
> +      # drop next release
> +      name = "stdio-skip-empty-iovec-when-buffering-is-disabled.patch";
> +      url = "https://git.musl-libc.org/cgit/musl/patch/?id=fde29c04adbab9d5b081bf6717b5458188647f1c";

right. But iirc we can't use `fetchpatch` in musl, or else `pkgsStdenv.musl` fails to eval:
```
error:
       … while evaluating x
         at /home/grimmauld/coding/nixpkgs/lib/trivial.nix:913:43:
          912|   */
          913|   throwIfNot = cond: msg: if cond then x: x else throw msg;
             |                                           ^
          914|

       … while evaluating an expression to select '__splicedPackages' on it
         at /home/grimmauld/coding/nixpkgs/pkgs/stdenv/booter.nix:170:1:
          169| # attributes, like NixOS, don't break when cross-compiling.
          170| pkgs.__splicedPackages
             | ^
          171|

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: function 'anonymous lambda' called with unexpected arguments 'nativeBuildInputs' and 'postFetch'
       at /home/grimmauld/coding/nixpkgs/pkgs/build-support/fetchurl/boot.nix:10:1:
            9|
           10| {
             | ^
           11|   url ? builtins.head urls
```

Do i fetchurl https://github.com/kraj/musl/commit/fde29c04adbab9d5b081bf6717b5458188647f1c instead (the patch source linked in the systemd PR), or do i vendor the patch?
