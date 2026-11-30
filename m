From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] level-zero: modernize
Date: Mon, 30 Nov 2026 20:17:29 +0000
Message-ID: <587363.rc4744923228@nixpkgs.nixlore.dev>
In-Reply-To: <587363.patch.023b3e3ef62e@nixpkgs.nixlore.dev>
References: <587363@nixpkgs.nixlore.dev> <587363.patch.023b3e3ef62e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587363#discussion_r4744923228
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/level-zero/package.nix b/pkgs/by-name/le/level-zero/package.nix
> @@ -38,13 +42,19 @@ stdenv.mkDerivation (finalAttrs: {
>      addDriverRunpath $out/lib/libze_loader.so
>    '';
>  
> +  postInstall = ''
> +    substituteInPlace $out/lib/pkgconfig/*.pc --replace-fail \
> +      'prefix=''${pcfiledir}/../../' \
> +      'prefix=${placeholder "out"}'
> +  '';

I would be more comfortable if that would be changed in the cmake code that generates this file.
