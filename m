From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.qtmultimedia: patch for pipewire and other
Date: Mon, 23 Feb 2026 06:50:50 +0000
Message-ID: <490318.rc2839316290@nixpkgs.nixlore.dev>
In-Reply-To: <490318.patch.c42f9c782f04@nixpkgs.nixlore.dev>
References: <490318@nixpkgs.nixlore.dev> <490318.patch.c42f9c782f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490318#discussion_r2839316290
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix b/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
> @@ -67,6 +74,22 @@ qtModule {
> [...]
> +        lib.makeLibraryPath [
> +          pipewire
> +          libva
> +          openssl
> +        ]
> +      } \
> +      --add-needed "libpipewire-0.3.so.0" \
> +      --add-needed "libva.so.2" \

As far as I can tell, all of the libva/libssl stuff is only used by the ffmpeg backend, which we, again, don't use and don't need.
