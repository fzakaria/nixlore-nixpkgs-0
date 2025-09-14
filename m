From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go: build PIE by default
Date: Sun, 14 Sep 2025 18:20:13 +0000
Message-ID: <442965.rc2347489369@nixpkgs.nixlore.dev>
In-Reply-To: <442965.patch.dbb57d8d86f6@nixpkgs.nixlore.dev>
References: <442965@nixpkgs.nixlore.dev> <442965.patch.dbb57d8d86f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442965#discussion_r2347489369
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.25.nix b/pkgs/development/compilers/go/1.25.nix
> @@ -92,6 +99,9 @@ stdenv.mkDerivation (finalAttrs: {
>    buildPhase = ''
>      runHook preBuild
>      export GOCACHE=$TMPDIR/go-cache
> +    if [ -f "$NIX_CC/nix-support/dynamic-linker" ]; then
> +      export GO_LDSO=$(cat $NIX_CC/nix-support/dynamic-linker)
> +    fi

Seems like this isn't quite right for cross, we end up bootstrapping a go that's linked to the cross target's dynamic linker.

```
> go: error obtaining buildID for go tool compile: fork/exec /build/go/pkg/tool/linux_amd64/compile: accessing a corrupted shared library
       > go: error obtaining buildID for go tool preprofile: fork/exec /build/go/pkg/tool/linux_amd64/preprofile: accessing a corrupted shared library
       > go tool dist: FAILED: /build/go/pkg/tool/linux_amd64/go_bootstrap install -a cmd/asm cmd/cgo cmd/compile cmd/link cmd/preprofile: exit status 1
```
