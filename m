From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: Make gccgo look like go
Date: Fri, 01 Aug 2025 14:40:40 +0000
Message-ID: <430137.rc2248161487@nixpkgs.nixlore.dev>
In-Reply-To: <430137.patch.335a0cc6465a@nixpkgs.nixlore.dev>
References: <430137@nixpkgs.nixlore.dev> <430137.patch.335a0cc6465a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430137#discussion_r2248161487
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

*Absolutely no clue if this is correct btw*.

The Go derivations set this in their own builds:
https://github.com/NixOS/nixpkgs/blob/9a8e5d37e74fcca70e84e356ad24431a22877f31/pkgs/development/compilers/go/1.24.nix#L70-L74

And there seems to be at least 1 user of these outside of the Go compilers, which is why I added these here:
https://github.com/NixOS/nixpkgs/blob/9a8e5d37e74fcca70e84e356ad24431a22877f31/pkgs/by-name/fa/fastly/package.nix#L51-L52

:woman_shrugging:
