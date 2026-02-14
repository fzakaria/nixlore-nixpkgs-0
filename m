From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.qtmultimedia: patch for pipewire and other
Date: Sat, 14 Feb 2026 07:07:41 +0000
Message-ID: <490318.rc2807136890@nixpkgs.nixlore.dev>
In-Reply-To: <490318.patch.c42f9c782f04@nixpkgs.nixlore.dev>
References: <490318@nixpkgs.nixlore.dev> <490318.patch.c42f9c782f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490318#discussion_r2807136890
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix b/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
> @@ -62,10 +68,21 @@ qtModule {
> [...]
> +      (replaceVars ./non-windows-patch-ffmpeg.patch {
> +        ffmpeg-lib = ffmpeg.dev;
> +      })
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isLinux [
> +      (replaceVars ./linux-patch-pipewire.patch {
> +        pipewire-lib = pipewire;
> +      })

This can probably be done with just a patchelf --add-needed/--add-rpath, to avoid having to patch things.
