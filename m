From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: juce_recommended_lto_flags -> ffat-lto-objects
Date: Wed, 07 Jan 2026 00:50:49 +0000
Message-ID: <477589.rc2666720345@nixpkgs.nixlore.dev>
In-Reply-To: <477589.rc2666691331@nixpkgs.nixlore.dev>
References: <477589@nixpkgs.nixlore.dev> <477589.rc2666691331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477589#discussion_r2666720345
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dexed/package.nix b/pkgs/by-name/de/dexed/package.nix
> @@ -68,6 +63,11 @@ stdenv.mkDerivation (finalAttrs: {
>      "-ljack"
>    ]);
>  
> +  env.NIX_CFLAGS_COMPILE = toString [
> +    # Accommodate -flto:

How about:
```
This package doesn't link without any lto workarounds.
Removing lto altogether gives bigger and slower binaries, so this is the best workaround so far.
```
