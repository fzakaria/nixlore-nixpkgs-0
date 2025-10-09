From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pygobject3: fix cross compilation
Date: Thu, 09 Oct 2025 20:59:50 +0000
Message-ID: <449349.rc2417947562@nixpkgs.nixlore.dev>
In-Reply-To: <449349.rc2415959297@nixpkgs.nixlore.dev>
References: <449349@nixpkgs.nixlore.dev> <449349.rc2415959297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449349#discussion_r2417947562
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygobject/3.nix b/pkgs/development/python-modules/pygobject/3.nix
> @@ -54,6 +54,12 @@ buildPythonPackage rec {
>      gobject-introspection # e.g. try building: python3Packages.urwid python3Packages.pydbus
>    ];
>  
> +  # Fixes https://github.com/NixOS/nixpkgs/issues/378447
> +  preConfigure = lib.optionalString (stdenv.hostPlatform != stdenv.targetPlatform) ''
> +    export PKG_CONFIG_PATH=${lib.getDev python}/lib/pkgconfig:$PKG_CONFIG_PATH

Because it tries using the python for the host
