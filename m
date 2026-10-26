From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] game-music-emu: enable strictDeps, enable structuredAttrs
Date: Mon, 26 Oct 2026 10:55:31 +0000
Message-ID: <577064.rc4376446002@nixpkgs.nixlore.dev>
In-Reply-To: <577064.rc4373830304@nixpkgs.nixlore.dev>
References: <577064@nixpkgs.nixlore.dev> <577064.rc4373830304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577064#discussion_r4376446002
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

Good catch, thanks!
Actually it should be moved into `outputChecks`: https://nix.dev/manual/nix/2.34/language/advanced-attributes.html#adv-attr-outputChecks , so I've done that.
