From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libcamera: refactor mesonFlags and other improvements
Date: Sun, 27 Sep 2026 13:10:08 +0000
Message-ID: <553394.rc4115468870@nixpkgs.nixlore.dev>
In-Reply-To: <553394.rc4018874819@nixpkgs.nixlore.dev>
References: <553394@nixpkgs.nixlore.dev> <553394.rc4018874819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553394#discussion_r4115468870
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcamera/package.nix b/pkgs/by-name/li/libcamera/package.nix
> @@ -112,36 +117,43 @@ stdenv.mkDerivation rec {
> [...]
> -    (lib.mesonEnable "rpi-awb-nn" false)
> -  ];
> +  mesonFlags =
> +    lib.mapAttrsToList lib.mesonEnable {
> +      v4l2 = true;
> +      tracing = true;
> +      pycamera = true;
> +      qcam = true;

Thanks, fixed
