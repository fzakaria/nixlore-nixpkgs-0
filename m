From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] warzone2100: add Darwin app bundle support
Date: Sun, 31 May 2026 15:01:52 +0000
Message-ID: <523847.rc3330404377@nixpkgs.nixlore.dev>
In-Reply-To: <523847.patch.7fd344e38b1d@nixpkgs.nixlore.dev>
References: <523847@nixpkgs.nixlore.dev> <523847.patch.7fd344e38b1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523847#discussion_r3330404377
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/warzone2100/package.nix b/pkgs/by-name/wa/warzone2100/package.nix
> @@ -143,9 +148,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> -  postInstall = lib.optionalString withVideos ''
> -    ln -sn ${sequences} $out/share/warzone2100/sequences.wz
> -  '';
> +  postInstall =
> +    (lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
> +      wrapProgram $out/bin/warzone2100 \
> +        --prefix PATH : ${lib.makeBinPath [ which ]}

what is this for?
