From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netatop: 3.1 -> 3.2.2 and fix build
Date: Fri, 07 Nov 2025 17:42:30 +0000
Message-ID: <459364.rc2504766445@nixpkgs.nixlore.dev>
In-Reply-To: <459364.patch.a10d60826423@nixpkgs.nixlore.dev>
References: <459364@nixpkgs.nixlore.dev> <459364.patch.a10d60826423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459364#discussion_r2504766445
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/netatop/default.nix b/pkgs/os-specific/linux/netatop/default.nix
> @@ -27,35 +28,42 @@ stdenv.mkDerivation {
> [...]
> -        */Makefile
> -    sed -i -e 's,/lib/modules.*extra,'$out'/lib/modules/${kernel.modDirVersion}/extra,' \
>          -e s,/usr,$out, \
> -        -e /init.d/d \
> -        -e /depmod/d \
> +        -e '/dkms /d' \
>          -e s,/lib/systemd,$out/lib/systemd, \
>          Makefile

Would it be better to use a patch or substituteInPlace here?
