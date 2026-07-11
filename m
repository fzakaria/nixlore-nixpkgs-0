From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp3: fix Darwin build
Date: Sat, 11 Jul 2026 11:45:12 +0000
Message-ID: <513484.rc3564069969@nixpkgs.nixlore.dev>
In-Reply-To: <513484.patch.4f6ad581f918@nixpkgs.nixlore.dev>
References: <513484@nixpkgs.nixlore.dev> <513484.patch.4f6ad581f918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513484#discussion_r3564069969
X-GitHub-Login: jtojnar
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

Is still relevant when we [now build these libraries relocatable](https://github.com/NixOS/nixpkgs/pull/526475#discussion_r3330876175) on Darwin? If yes, we might want to patch [gegl loading logic](https://github.com/GNOME/gegl/blob/11b950de49d7d625c8452b61510f491f094b447e/gegl/gegl-init.c#L717) upstream instead.
