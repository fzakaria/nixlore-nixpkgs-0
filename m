From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: fix tests issues
Date: Sun, 28 Sep 2025 11:57:53 +0000
Message-ID: <446589.rc2385607087@nixpkgs.nixlore.dev>
In-Reply-To: <446589.rc2385599281@nixpkgs.nixlore.dev>
References: <446589@nixpkgs.nixlore.dev> <446589.rc2385599281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446589#discussion_r2385607087
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sssd/default.nix b/pkgs/os-specific/linux/sssd/default.nix
> @@ -72,8 +73,18 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-JN4GVx5rBfNBLaMpLcKgyd+CyNDafz85BXUcfg5kDXQ=";
>    };
>  
> +  patches = [
> +    (replaceVars ./fix-ldb-modules-path.patch {

No, it will **not** work.

`placeholder` does not work like that. `placeholder` returns some kind of UUID which just maps to "out".

When nix then *builds* the derivation that `replaceVars` returns, this placeholder is replaced with the outpath.

It doesn't matter whether you define that in a `let` block or directly as argument - this makes *zero* difference.
