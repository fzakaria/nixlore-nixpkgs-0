From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp3: fix Darwin build
Date: Mon, 20 Jul 2026 00:10:27 +0000
Message-ID: <513484.rc3611614542@nixpkgs.nixlore.dev>
In-Reply-To: <513484.rc3564069969@nixpkgs.nixlore.dev>
References: <513484@nixpkgs.nixlore.dev> <513484.rc3564069969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513484#discussion_r3611614542
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
> @@ -265,19 +302,33 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      # Silence fontconfig warnings about missing config during tests
>      FONTCONFIG_FILE = makeFontsConf {
>        fontDirectories = [ ];
>      };
> +  }
> +  // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
> +    # Needed when running GIMP during the build.
> +    BABL_PATH = "${babl}/lib/babl-0.1";

No, I have been able to remove it, thank you!
