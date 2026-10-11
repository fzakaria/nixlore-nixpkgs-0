From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnum4: build offline html documentation
Date: Sun, 11 Oct 2026 14:55:21 +0000
Message-ID: <572806.rc4242014003@nixpkgs.nixlore.dev>
In-Reply-To: <572806.rc4241876098@nixpkgs.nixlore.dev>
References: <572806@nixpkgs.nixlore.dev> <572806.rc4241876098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572806#discussion_r4242014003
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnum4/package.nix b/pkgs/by-name/gn/gnum4/package.nix
> @@ -74,4 +75,22 @@ stdenv.mkDerivation (finalAttrs: {
>      platforms = lib.platforms.unix ++ lib.platforms.windows;
>    };
>  
> +  passthru = {
> +    # Separate derivation due bootstrapping and cyclic dependencies.
> +    doc = stdenv.mkDerivation {

Nope, but it prevents us from using our current `texinfo` package.
