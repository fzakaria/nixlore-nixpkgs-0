From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlkit: also install barry
Date: Fri, 26 Jun 2026 15:53:03 +0000
Message-ID: <528275.rc3482570153@nixpkgs.nixlore.dev>
In-Reply-To: <528275.patch.56374d7ba0a1@nixpkgs.nixlore.dev>
References: <528275@nixpkgs.nixlore.dev> <528275.patch.56374d7ba0a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528275#discussion_r3482570153
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ml/mlkit/package.nix b/pkgs/by-name/ml/mlkit/package.nix
> @@ -54,7 +58,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      license = lib.licenses.gpl2Plus;
> -    platforms = lib.platforms.unix;
> +    platforms = [
> +      "aarch64-darwin"
> +      "aarch64-linux"
> +      "x86_64-darwin"
> +      "x86_64-linux"
> +    ];

Might be better to limit that even further: There is some inline assembly in (at least) [`/src/Runtime/Region.c`](https://github.com/melsman/mlkit/blob/8561fe6ad949b84f83e8b78508b720ceccabe902/src/Runtime/Region.c#L806-L814) that is specific to x86, and causes build failures on i.e. aarch64-linux:

aarch64-linux: https://hydra.nixos.org/build/329347577

```
gcc -c -DPROFILING -Wall -std=gnu99 -fPIC -g -O2 -o Region-p.o Region.c
/build/ccRsadOd.s: Assembler messages:
/build/ccRsadOd.s:1250: Error: unknown mnemonic `movq' -- `movq %rsp,x3'
make[2]: *** [Makefile:63: Region-p.o] Error 1
```

(Darwin uses Clang, which instead uses the inline assembly with a generic `mov`. aarch64-darwin fails horribly in the tests, and x86_64-darwin's Clang is unhappy with the `mov` code being 32-bit while targeting 64-bit. Latter is maybe not too interesting though, since x86_64-darwin is on its way out in Nixpkgs anyway.)

That `movq` [has been there for 4 years](https://github.com/melsman/mlkit/commit/4cd5796408c666ac6467a2ad7ddd5580048fe4ab#diff-495d9a90a9fec0572458f6afe26167ab918611ff87e9cb51359ddc5bd9c75b4e), and I don't see any tickets about this breaking other archs on the repo. Non-x86 might work if you patch out the `-DPROFILING` from [`/src/Runtime/Makefile.in`](https://github.com/melsman/mlkit/blob/8561fe6ad949b84f83e8b78508b720ceccabe902/src/Runtime/Makefile.in), but I haven't checked that. Considering that, the most honest `meta.platform` setting that avoids doomed-to-fail build attempts on Hydra *might* be:

```suggestion
    platforms = [ "x86_64-linux" ];
```
