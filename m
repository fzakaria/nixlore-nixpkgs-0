From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avd-fw: 0.1 -> 0.2
Date: Thu, 05 Nov 2026 10:40:12 +0000
Message-ID: <581622.rc4479417616@nixpkgs.nixlore.dev>
In-Reply-To: <581622.rc4434966646@nixpkgs.nixlore.dev>
References: <581622@nixpkgs.nixlore.dev> <581622.rc4434966646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581622#discussion_r4479417616
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avd-fw/package.nix b/pkgs/by-name/av/avd-fw/package.nix
> @@ -27,10 +28,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      meson
>    ];
>  
> +  postPatch = ''
> +    meson rewrite kwargs set project / version '${finalAttrs.version}'
> +  '';
> +
> +  mesonBuildType = "release"; # plain by default, is this okay?

Did that.
