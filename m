From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.morse-driver: init at 1.16.4
Date: Tue, 04 Nov 2025 18:28:01 +0000
Message-ID: <458358.rc2491655535@nixpkgs.nixlore.dev>
In-Reply-To: <458358.patch.9dfea99101f1@nixpkgs.nixlore.dev>
References: <458358@nixpkgs.nixlore.dev> <458358.patch.9dfea99101f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458358#discussion_r2491655535
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/morse-driver/default.nix b/pkgs/os-specific/linux/morse-driver/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    ./0001-fix-resolve-build-issues-with-latest-Linux-kernels-6.patch
> +  ];
> +
> +  nativeBuildInputs = kernel.moduleBuildDependencies;
> +  hardeningDisable = [ "pic" ];
> +
> +  makeFlags = [
> +    "ARCH=${kernel.arch or stdenv.hostPlatform.linuxArch}"

Why not use kernelModuleMakeFlags?
