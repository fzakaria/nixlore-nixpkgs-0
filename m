From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunshine: 2025.924.154138 -> 2026.516.143833
Date: Tue, 19 May 2026 20:57:58 +0000
Message-ID: <521906.rc3269579413@nixpkgs.nixlore.dev>
In-Reply-To: <521906.patch.391d69d88051@nixpkgs.nixlore.dev>
References: <521906@nixpkgs.nixlore.dev> <521906.patch.391d69d88051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521906#discussion_r3269579413
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sunshine/package.nix b/pkgs/by-name/su/sunshine/package.nix
> @@ -60,24 +63,48 @@
> [...]
>    stdenv' = if cudaSupport then cudaPackages.backendStdenv else stdenv;
> +
> +  # Upstream's cmake fetches a pre-built ffmpeg from LizardByte/build-deps at
> +  # configure time. We can't do network I/O during the build, so fetch it via
> +  # a fixed-output derivation and point cmake at it via FFMPEG_PREPARED_BINARIES.
> +  # The tag must match the commit of the third-party/build-deps submodule pinned
> +  # in the Sunshine release.
> +  buildDepsTag = "v2026.516.30821";

Can't we use our ffmpeg?
