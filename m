From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] game-music-emu: enable strictDeps, enable structuredAttrs
Date: Mon, 26 Oct 2026 12:26:14 +0000
Message-ID: <577064.rc4377174312@nixpkgs.nixlore.dev>
In-Reply-To: <577064.rc4373830304@nixpkgs.nixlore.dev>
References: <577064@nixpkgs.nixlore.dev> <577064.rc4373830304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577064#discussion_r4377174312
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/game-music-emu/package.nix b/pkgs/by-name/ga/game-music-emu/package.nix
> @@ -31,6 +33,8 @@ stdenv.mkDerivation (finalAttrs: {
>      remove-references-to -t ${stdenv.cc.cc} "$(readlink -f $out/lib/libgme.so)"
>    '';
>  
> +  __structuredAttrs = true;

Actually, the old situation would've worked as well because [stdenv takes care of it](https://github.com/NixOS/nixpkgs/blob/eaad74a98fa0306471dc64c6a1db41221703fd0a/pkgs/stdenv/generic/make-derivation.nix#L886-L890), but it's still nicer to explicitly use the new way.
