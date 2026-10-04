From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt6.qtmultimedia: fix PipeWire runtime loading
Date: Sun, 04 Oct 2026 16:20:07 +0000
Message-ID: <569859.rc4178414558@nixpkgs.nixlore.dev>
In-Reply-To: <569859.patch.1035fcecc336@nixpkgs.nixlore.dev>
References: <569859@nixpkgs.nixlore.dev> <569859.patch.1035fcecc336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569859#discussion_r4178414558
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix b/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
> @@ -65,6 +65,13 @@ qtModule {
>      ./windows-resolve-function-name.patch
>    ];
>  
> +  # QLibrary loads through QtCore, so QtMultimedia's RUNPATH cannot supply this.
> +  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    substituteInPlace src/multimedia/pipewire/qpipewire_symbolloader.cpp \

This should probably be a patch processed with `replaceVars`, would help avoid the excessive quoting.
