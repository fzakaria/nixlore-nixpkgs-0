From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pike: init at v8.0.2020
Date: Mon, 21 Jul 2025 20:33:23 +0000
Message-ID: <427071.rc2220257517@nixpkgs.nixlore.dev>
In-Reply-To: <427071.patch.3321f37e3252@nixpkgs.nixlore.dev>
References: <427071@nixpkgs.nixlore.dev> <427071.patch.3321f37e3252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427071#discussion_r2220257517
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pike/package.nix b/pkgs/by-name/pi/pike/package.nix
> @@ -0,0 +1,196 @@
> [...]
> +
> +  makeFlags = [ "INSTALLARGS=--traditional" ];
> +
> +  postInstall = ''
> +    patchShebangs $out/bin
> +  '';
> +
> +  passthru.updateScript = unstableGitUpdater { };

Based upon the github repo this should be tagged and not an unstableGitUpdater I believe.
```suggestion
  version = "8.0.1982";

  src = fetchFromGitHub {
    owner = "pikelang";
    repo = "Pike";
    tag = "v${finalAttrs.version}";
    sha256 = "";
  };

  nativeBuildInputs = [
    pkg-config
    bison
    flex
    autoconf
    automake
    libtool
    pike-bootstrap # built above
  ];

  buildInputs = [
    gmp
    pcre
    nettle
    libjpeg
    libpng
    libtiff
    freetype
    sqlite
    libmysqlclient
    postgresql
    openssl
    zlib
    bzip2
    gdbm
    libffi
    expat
    libxml2
    libxslt
    gtk3
    pango
    cairo
    glib
    SDL2
    libGL
  ];

  # Pike uses a custom build system
  preConfigure = ''
    patchShebangs .
    cd src

    # Set RUNPIKE to use our bootstrap Pike
    export RUNPIKE="${pike-bootstrap}/bin/pike"
    export PIKE="${pike-bootstrap}/bin/pike"

    ./run_autoconfig
  '';

  configureFlags = [
    "--with-gmp"
    "--with-nettle"
    "--with-mysql=${libmysqlclient}"
    "--with-postgres"
    "--with-gtk"
    "--with-sdl"
    "--with-gl"
  ];

  makeFlags = [ "INSTALLARGS=--traditional" ];

  postInstall = ''
    patchShebangs $out/bin
  '';

  passthru.updateScript = nix-update-script { };
```
