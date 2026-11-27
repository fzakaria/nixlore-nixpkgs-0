From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvtop: 3.3.2 -> 3.4.0, merge nvtopPackages into a single package
Date: Fri, 27 Nov 2026 01:01:25 +0000
Message-ID: <586196.rc4714672764@nixpkgs.nixlore.dev>
In-Reply-To: <586196.rc4712892652@nixpkgs.nixlore.dev>
References: <586196@nixpkgs.nixlore.dev> <586196.rc4712892652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586196#discussion_r4714672764
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvtop/package.nix b/pkgs/by-name/nv/nvtop/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +  apple ? stdenv.hostPlatform.isDarwin,
> +  ascend ? false, # Requires libdcmi, which is not packaged yet
> +  enflame ? stdenv.hostPlatform.isLinux,
> +  intel ? stdenv.hostPlatform.isLinux,
> +  ixml ? stdenv.hostPlatform.isLinux,
> +  metax ? stdenv.hostPlatform.isLinux,
> +  msm ? stdenv.hostPlatform.isLinux,
> +  nvidia ? stdenv.hostPlatform.isLinux,

Neither is needed at build time.

The nvidia backend dlopens `libnvidia-ml.so` at runtime, and `autoAddDriverRunpath` adds `/run/opengl-driver/lib` to the binary's RUNPATH where NixOS exposes the driver libraries when `hardware.nvidia` is enabled.

The amd backend only uses libdrm, not ROCm.
