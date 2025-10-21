From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] various: migrate applications/audio to by-name/ part 2
Date: Tue, 21 Oct 2025 13:07:56 +0000
Message-ID: <454032.rc2448186680@nixpkgs.nixlore.dev>
In-Reply-To: <454032.patch.acb5e4763e15@nixpkgs.nixlore.dev>
References: <454032@nixpkgs.nixlore.dev> <454032.patch.acb5e4763e15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454032#discussion_r2448186680
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ia/iannix/package.nix b/pkgs/by-name/ia/iannix/package.nix
> @@ -1,15 +1,13 @@
> [...]
> -  qtbase,
> -  qtscript,
> -  qmake,
> +  libsForQt5,
>  }:
>  
> -mkDerivation {
> +stdenv.mkDerivation (finalAttrs: {

`finalAttrs` should not be used "just because". It only makes sense... if you *actually use it*. In this case, I can't find any reference to it, so it doesn't make sense to add it.
