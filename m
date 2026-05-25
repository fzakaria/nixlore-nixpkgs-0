From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunshine: 2025.924.154138 -> 2026.516.143833
Date: Mon, 25 May 2026 18:28:40 +0000
Message-ID: <521906.rc3299506588@nixpkgs.nixlore.dev>
In-Reply-To: <521906.rc3284862608@nixpkgs.nixlore.dev>
References: <521906@nixpkgs.nixlore.dev> <521906.rc3284862608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521906#discussion_r3299506588
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sunshine/package.nix b/pkgs/by-name/su/sunshine/package.nix
> @@ -60,24 +63,48 @@
> [...]
> +    }
> +    .${stdenv.hostPlatform.system}
> +      or (throw "sunshine: unsupported system ${stdenv.hostPlatform.system} for prebuilt ffmpeg");
> +  ffmpegPrebuilt = fetchzip {
> +    url = "https://github.com/LizardByte/build-deps/releases/download/${buildDepsTag}/${ffmpegArch}-ffmpeg.tar.gz";
> +    hash =
> +      {
> +        x86_64-linux = "sha256-H0VsLwcn/RaVZXH0ewA2ZeIfl9/pH7RFgxLJZiNRC98=";

This package is right now only used on linux.
