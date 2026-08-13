From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libcamera: 0.7.0 -> 0.7.2
Date: Thu, 13 Aug 2026 16:05:54 +0000
Message-ID: <530557.rc3777007497@nixpkgs.nixlore.dev>
In-Reply-To: <530557.patch.038675afe21c@nixpkgs.nixlore.dev>
References: <530557@nixpkgs.nixlore.dev> <530557.patch.038675afe21c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530557#discussion_r3777007497
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcamera/package.nix b/pkgs/by-name/li/libcamera/package.nix
> @@ -109,10 +117,15 @@ stdenv.mkDerivation rec {
> [...]
>      (lib.mesonEnable "qcam" withQcam)
> +    (lib.mesonEnable "apps-output-dng" withQcam)
> +    (lib.mesonEnable "cam-output-sdl2" withQcam)
> +    (lib.mesonEnable "cam-jpeg" withQcam)
> +    (lib.mesonEnable "softisp-gpu" withSoftispGPU)
>      "-Dlibunwind=disabled"
> +    "-Dlibdw=disabled"
>      "-Dlc-compliance=disabled" # tries unconditionally to download gtest when enabled

We could use mesonEnable with a static false here
