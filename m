From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: Make gccgo look like go
Date: Wed, 10 Sep 2025 14:13:59 +0000
Message-ID: <430137.rc2336919281@nixpkgs.nixlore.dev>
In-Reply-To: <430137.rc2248161487@nixpkgs.nixlore.dev>
References: <430137@nixpkgs.nixlore.dev> <430137.rc2248161487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430137#discussion_r2336919281
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -428,6 +428,17 @@ stdenvNoCC.mkDerivation {
> [...]
> +  // optionalAttrs cc.langGo or false {
> +    # So gccgo looks more like go
> +
> +    inherit (targetPlatform.go) GOOS GOARCH GOARM;
> +
> +    # go derivations say these must match the building system, not the host one
> +    GOHOSTOS = buildPlatform.go.GOOS;
> +    GOHOSTARCH = buildPlatform.go.GOARCH;

Doesn't seem to break anything when building the known-working packages in the OP natively.

Cross doesn't seem to work in either case, because `buildGoModule` expects a `go` binary, while GCC prefixes it with the platform triplet.

https://github.com/NixOS/nixpkgs/blob/e4e4f231a697fcaa98d46cc1bd88248395055bd5/pkgs/build-support/go/module.nix#L329

```
Building subPackage .
/nix/store/kjzpn4ladg56z2pl21zgjad9qv2m8rvb-stdenv-linux/setup: line 1784: go: command not found
```

```
↪ ll /nix/store/3cp32s4dgmzsj7n6rkgiz1ax2vbdw8b4-powerpc64-unknown-linux-gnuabielfv1-gccgo-wrapper-14.3.0/bin/*go
-r-xr-xr-x 1 root root 12K Jan  1  1970 /nix/store/3cp32s4dgmzsj7n6rkgiz1ax2vbdw8b4-powerpc64-unknown-linux-gnuabielfv1-gccgo-wrapper-14.3.0/bin/powerpc64-unknown-linux-gnuabielfv1-gccgo
-r-xr-xr-x 1 root root 441 Jan  1  1970 /nix/store/3cp32s4dgmzsj7n6rkgiz1ax2vbdw8b4-powerpc64-unknown-linux-gnuabielfv1-gccgo-wrapper-14.3.0/bin/powerpc64-unknown-linux-gnuabielfv1-go
```

If we wanted to fix that, then I think we should either consistently change those calls to `$GO` and setup that environment variable appropriately, or change `buildGoModule` to check for gccgo and add a prefix (meh), or add a `go` symlink in the cc wrapper for cross gccgo (*mehhhhh*).

But I'm not *dying* to have cross working for this right now, so I'd be fine with leaving this known-broken for now.
