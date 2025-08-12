From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Move all stdenv lookups out of mkDerivation
Date: Tue, 12 Aug 2025 17:01:02 +0000
Message-ID: <431756.rc2270571627@nixpkgs.nixlore.dev>
In-Reply-To: <431756.patch.7151ae1bcdc0@nixpkgs.nixlore.dev>
References: <431756@nixpkgs.nixlore.dev> <431756.patch.7151ae1bcdc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431756#discussion_r2270571627
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -173,6 +173,83 @@ let
> [...]
> +    extraSandboxProfile
> +    __extraImpureHostDeps
> +    ;
> +
> +  stdenvHasCC = stdenv.hasCC;
> +  stdenvShell = stdenv.shell;
> +
> +  inherit (buildPlatform) system;

I'd prefer to revert this particular change. It makes the name `system` be visible to a much wider swath of code; the previous state, where it was confined to a attribute name in `derivationArg`, seems much more wise.
