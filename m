From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: fix cygwin build
Date: Wed, 03 Dec 2025 17:57:41 +0000
Message-ID: <467538.rc2586106665@nixpkgs.nixlore.dev>
In-Reply-To: <467538@nixpkgs.nixlore.dev>
References: <467538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467538#discussion_r2586106665
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libedit/package.nix b/pkgs/by-name/li/libedit/package.nix
> @@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    patches = [
> -    ./01-cygwin.patch
> +    (if stdenv.hostPlatform.isCygwin then ./01-cygwin-new.patch else ./01-cygwin.patch)

This is just to avoid a mass rebuild, I take it?
