From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacious: fix plugin translations
Date: Sun, 18 Oct 2026 09:38:48 +0000
Message-ID: <575513.rc4306538507@nixpkgs.nixlore.dev>
In-Reply-To: <575513.patch.3b623d5b8ff0@nixpkgs.nixlore.dev>
References: <575513@nixpkgs.nixlore.dev> <575513.patch.3b623d5b8ff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575513#discussion_r4306538507
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audacious-bare/package.nix b/pkgs/by-name/au/audacious-bare/package.nix
> @@ -42,6 +42,7 @@ stdenv.mkDerivation rec {
>    postInstall = lib.optionalString withPlugins ''
>      ln -s ${audacious-plugins}/lib/audacious $out/lib
>      ln -s ${audacious-plugins}/share/audacious/Skins $out/share/audacious/
> +    lndir -silent ${audacious-plugins}/share/locale $out/share/locale

Maybe we should just symbolic link the whole `${audacious-plugins}/share` directory instead?
