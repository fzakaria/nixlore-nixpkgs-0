From: "c31io" <c31io@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] todesk: 4.7.2.0 -> 4.9.8.1
Date: Mon, 14 Sep 2026 08:29:33 +0000
Message-ID: <563106.rc4003426444@nixpkgs.nixlore.dev>
In-Reply-To: <563106.patch.c58c6308bd56@nixpkgs.nixlore.dev>
References: <563106@nixpkgs.nixlore.dev> <563106.patch.c58c6308bd56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563106#discussion_r4003426444
X-GitHub-Login: c31io
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/todesk/package.nix b/pkgs/by-name/to/todesk/package.nix
> @@ -102,16 +102,25 @@ buildFHSEnv {
> [...]
> +    "--bind /var/lib/todesk /opt/todesk/config"
>      "--bind ${todesk-unwrapped}/bin /opt/todesk/bin"
>      "--bind /var/lib/todesk /etc/todesk" # service write uuid here. Such a pain!
>    ]; # soft link doesn't work so that we should bind ourselves
>    runScript = writeShellScript "ToDesk.sh" ''
>      export LIBVA_DRIVER_NAME=iHD
>      export LIBVA_DRIVERS_PATH=${todesk-unwrapped}/bin
> +    export GDK_BACKEND=x11

Won't run without forcing X11, which is also forced by the upstream .deb
