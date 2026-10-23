From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.lenovo-legion-module: install module through modules_install
Date: Fri, 23 Oct 2026 11:17:32 +0000
Message-ID: <575468.rc4358942112@nixpkgs.nixlore.dev>
In-Reply-To: <575468.rc4358864142@nixpkgs.nixlore.dev>
References: <575468@nixpkgs.nixlore.dev> <575468.rc4358864142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575468#discussion_r4358942112
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lenovo-legion/default.nix b/pkgs/os-specific/linux/lenovo-legion/default.nix
> @@ -26,8 +26,18 @@ stdenv.mkDerivation {
> [...]
>  
> +  installTargets = [ "modules_install" ];
> +  installFlags = [
> +    "-C"
> +    "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
> +    "M=$(PWD)"
> +  ];
> +  installPhase = "";

Me copied from some personal config and believed `installPhase = ""` is necessary (it's actually not). 😅
