From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: Make gccgo look like go
Date: Tue, 09 Sep 2025 19:38:38 +0000
Message-ID: <430137.rc2334593178@nixpkgs.nixlore.dev>
In-Reply-To: <430137.rc2248161487@nixpkgs.nixlore.dev>
References: <430137@nixpkgs.nixlore.dev> <430137.rc2248161487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430137#discussion_r2334593178
X-GitHub-Login: alyssais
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

Do you care about that one package? If not, do we need this now, or could we revisit it later when it might be more obvious what's correct?
