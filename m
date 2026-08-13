From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libcamera: 0.7.0 -> 0.7.2
Date: Thu, 13 Aug 2026 16:06:15 +0000
Message-ID: <530557.rc3777009865@nixpkgs.nixlore.dev>
In-Reply-To: <530557.patch.038675afe21c@nixpkgs.nixlore.dev>
References: <530557@nixpkgs.nixlore.dev> <530557.patch.038675afe21c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530557#discussion_r3777009865
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcamera/package.nix b/pkgs/by-name/li/libcamera/package.nix
> @@ -18,21 +18,26 @@
> [...]
> +  libglvnd,
>    withTracing ? lib.meta.availableOn stdenv.hostPlatform lttng-ust,
>    lttng-ust, # withTracing
> -  withQcam ? false,
> -  qt6, # withQcam
> -  libtiff, # withQcam
> +  withSoftispGPU ? true, # software ISP GPU acceleration
> +  withQcam ? false, # cannot be enabled per default as it causes infinite recursion

Can we add a top-level alias entry to make sure this builds?
