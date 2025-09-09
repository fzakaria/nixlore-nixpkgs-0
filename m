From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: Make gccgo look like go
Date: Tue, 09 Sep 2025 19:54:41 +0000
Message-ID: <430137.rc2334626114@nixpkgs.nixlore.dev>
In-Reply-To: <430137.rc2248161487@nixpkgs.nixlore.dev>
References: <430137@nixpkgs.nixlore.dev> <430137.rc2248161487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430137#discussion_r2334626114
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

I don't think I care about this particular package right now. I think Go itself only cares about these for cross-compiling, so I don't *think* it's important for native compilation either? Just in case, let me check if anything blows up without this…
