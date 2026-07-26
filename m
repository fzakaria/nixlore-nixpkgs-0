From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanoboyadvance: 1.8.2 -> 1.8.3
Date: Sun, 26 Jul 2026 16:11:19 +0000
Message-ID: <538223.rc3652892658@nixpkgs.nixlore.dev>
In-Reply-To: <538223.patch.334f97463d98@nixpkgs.nixlore.dev>
References: <538223@nixpkgs.nixlore.dev> <538223.patch.334f97463d98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538223#discussion_r3652892658
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nanoboyadvance/package.nix b/pkgs/by-name/na/nanoboyadvance/package.nix
> @@ -22,39 +25,50 @@ let
> [...]
> -    libunarr
> +    qt6.qtsvg
> +    qt6.qtbase
> +    zlib
> +    bzip2
> +    xz
> +    gtk3
>    ];

`unarr` headers and files are being installed by mistake, you can do this to turn it off.

```suggestion

  postPatch = ''
    # don’t install unarr library to the package output
    substituteInPlace thirdparty/CMakeLists.txt \
      --replace-fail 'add_subdirectory(unarr-1.1.1-patch)' 'add_subdirectory(unarr-1.1.1-patch EXCLUDE_FROM_ALL)'
  '';

```
