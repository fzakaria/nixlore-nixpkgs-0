From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libcamera: refactor mesonFlags and other improvements
Date: Tue, 15 Sep 2026 18:47:20 +0000
Message-ID: <553394.rc4019078928@nixpkgs.nixlore.dev>
In-Reply-To: <553394.patch.2cb012041b6a@nixpkgs.nixlore.dev>
References: <553394@nixpkgs.nixlore.dev> <553394.patch.2cb012041b6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553394#discussion_r4019078928
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcamera/package.nix b/pkgs/by-name/li/libcamera/package.nix
> @@ -112,36 +117,43 @@ stdenv.mkDerivation rec {
> [...]
> -    # we don't have tensorflow-lite to build this
> -    (lib.mesonEnable "rpi-awb-nn" false)
> -  ];
> +  mesonFlags =
> +    lib.mapAttrsToList lib.mesonEnable {
> +      v4l2 = true;
> +      tracing = true;
> +      pycamera = true;

Was enabling this on purpose? This is python bindings, which seems fine to me - but may need some work to register this in 'python-packages.nix` to make it work on various python versions, and import check hook and such.
