From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.nvidiaPackages.production: 580.142 -> 595.58.03
Date: Tue, 24 Mar 2026 19:19:52 +0000
Message-ID: <503107.rc2983781207@nixpkgs.nixlore.dev>
In-Reply-To: <503107.rc2983716289@nixpkgs.nixlore.dev>
References: <503107@nixpkgs.nixlore.dev> <503107.rc2983716289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503107#discussion_r2983781207
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -157,6 +157,16 @@ rec {
>    # If you add a legacy driver here, also update `top-level/linux-kernels.nix`,
>    # adding to the `nvidia_x11_legacy*` entries.
>  
> +  # LTSB supported until Aug 2028
> +  legacy_580 = generic {

Something like:

> The default NVIDIA drivers no longer support Maxwell (GTX 1xxx) or older GPUs. Pin the nvidia package to `config.boot.kernelPackages.nvidiaPackages.legacy_580` for continued support.
