From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udev rules for tuxedo drivers
Date: Fri, 19 Sep 2025 02:53:22 +0000
Message-ID: <444087.rc2361609324@nixpkgs.nixlore.dev>
In-Reply-To: <444087.patch.62aeb4379185@nixpkgs.nixlore.dev>
References: <444087@nixpkgs.nixlore.dev> <444087.patch.62aeb4379185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444087#discussion_r2361609324
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tuxedo-drivers/default.nix b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
> @@ -26,6 +27,9 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    postInstall = ''
>      echo "Running postInstallhook"
> +    substituteInPlace usr/lib/udev/rules.d/* \
> +      --replace-quiet "/bin/bash" "${lib.getExe pkgsHostHost.bash}" \

I think `pkgsHostHost` is actually the same as `pkgs` even in a `buildPlatform` != `hostPlatform` scenario?
So this could just be `bash` and that's probably what everybody else is doing?
