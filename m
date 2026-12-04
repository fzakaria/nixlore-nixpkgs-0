From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio: support aarch64-darwin
Date: Fri, 04 Dec 2026 11:02:53 +0000
Message-ID: <591713.rc4798929637@nixpkgs.nixlore.dev>
In-Reply-To: <591713.patch.ff393d727d36@nixpkgs.nixlore.dev>
References: <591713@nixpkgs.nixlore.dev> <591713.patch.ff393d727d36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591713#discussion_r4798929637
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
> @@ -219,19 +449,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      (lib.optionalString browserSupport ''
> +        # Link cef components again after patchelfing other libs
> +        ln -sf ${cef}/${cef.buildType}/* $out/lib/obs-modules/core/
> +      '')
> +    ]
> +  );
>  
>    passthru.updateScript = nix-update-script { };

I think it would be a good idea to passthru the customm cef build

You'll also need a custom update script to support the fetchurl in the above letblocks. They will never be updated with nix-update-script
