From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bettbox: init at 1.20.3
Date: Thu, 03 Dec 2026 14:50:57 +0000
Message-ID: <555131.rc4786491200@nixpkgs.nixlore.dev>
In-Reply-To: <555131.patch.0b2ee2b7d394@nixpkgs.nixlore.dev>
References: <555131@nixpkgs.nixlore.dev> <555131.patch.0b2ee2b7d394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555131#discussion_r4786491200
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bettbox/package.nix b/pkgs/by-name/be/bettbox/package.nix
> @@ -0,0 +1,218 @@
> [...]
> +
> +  customSourceBuilders = {
> +    code_forge =
> +      { version, src, ... }:
> +      let
> +        rustDeps = finalAttrs.passthru.code_forge-rust;
> +      in
> +      stdenv.mkDerivation {

The top-level derivation now has strictDeps / structuredAttrs enabled by default, but it would be nice to have them enabled (explicitly) here as well (and in the other `mkDerivation` and `runCommand` below).
