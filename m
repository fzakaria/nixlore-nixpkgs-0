From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haunt: adopt unmaintained package
Date: Mon, 21 Jul 2025 08:51:20 +0000
Message-ID: <426709.rc2218557677@nixpkgs.nixlore.dev>
In-Reply-To: <426709.rc2218070369@nixpkgs.nixlore.dev>
References: <426709@nixpkgs.nixlore.dev> <426709.rc2218070369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426709#discussion_r2218557677
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/haunt/package.nix b/pkgs/by-name/ha/haunt/package.nix
> @@ -32,8 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
>      guile-reader
>    ];
>  
> -  # Test suite is non-deterministic in later versions
> -  doCheck = false;
> +  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;

This isn't necessarily required due to that workaround, but I believe it's still recommended to follow this pattern. After all, the TODO specifically says to "remove when no package has `doCheck = true`", implying `doCheck = true` is not ideal behavior at the very least, and this workaround (hopefully) won't be around forever

The [cross packaging cookbook](https://nixos.org/manual/nixpkgs/stable/#cross-testsuite-runs-host-code) also specifically mentions to use this pattern when checks run native code - though `doCheck = true` is still used in the manual elsewhere, so I dunno
