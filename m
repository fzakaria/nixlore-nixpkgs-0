From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] various: use installFonts hook
Date: Fri, 16 Oct 2026 04:03:36 +0000
Message-ID: <495715.rc4290810875@nixpkgs.nixlore.dev>
In-Reply-To: <495715.rc3269367235@nixpkgs.nixlore.dev>
References: <495715@nixpkgs.nixlore.dev> <495715.rc3269367235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495715#discussion_r4290810875
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kh/khmeros/package.nix b/pkgs/by-name/kh/khmeros/package.nix
> @@ -13,14 +14,7 @@ stdenvNoCC.mkDerivation rec {
> [...]
> -    runHook preInstall
> -
> -    mkdir -p $out/share/fonts
> -    cp *.ttf $out/share/fonts
> -
> -    runHook postInstall
> -  '';
> +  nativeBuildInputs = [ installFonts ];

Thanks, but the khmeros tarball doesn't contain a `__MACOSX` directory, only the `.ttf` files and Debian's `.pc/` quilt metadata, and the output only has `share/fonts/truetype/*.ttf`. `rm -r __MACOSX` would fail here since the directory doesn't exist. Did you mean a different package?
