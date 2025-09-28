From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: fix tests issues
Date: Sun, 28 Sep 2025 11:59:57 +0000
Message-ID: <446589.rc2385612438@nixpkgs.nixlore.dev>
In-Reply-To: <446589.rc2385599281@nixpkgs.nixlore.dev>
References: <446589@nixpkgs.nixlore.dev> <446589.rc2385599281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446589#discussion_r2385612438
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

As an exercise, you can do the following: Hop into a `nix repl` session and do `placeholder "out"`. With the logic that you applied, this should not even work, because you'd expect this to be "context aware". But it returns something despite missing all context.
