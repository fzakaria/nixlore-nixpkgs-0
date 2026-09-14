From: "c31io" <c31io@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] todesk: 4.7.2.0 -> 4.9.8.1
Date: Mon, 14 Sep 2026 08:31:05 +0000
Message-ID: <563106.rc4003436792@nixpkgs.nixlore.dev>
In-Reply-To: <563106.patch.c58c6308bd56@nixpkgs.nixlore.dev>
References: <563106@nixpkgs.nixlore.dev> <563106.patch.c58c6308bd56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563106#discussion_r4003436792
X-GitHub-Login: c31io
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/todesk/package.nix b/pkgs/by-name/to/todesk/package.nix
> @@ -102,16 +102,25 @@ buildFHSEnv {
> [...]
> +    xcbutilwm
>    ];
>    extraBwrapArgs = [
>      "--tmpfs /opt/todesk"
> -    "--bind /var/lib/todesk /opt/todesk/config" # create the folder before bind to avoid permission denided.
> +    # /var/lib/todesk must already exist: bwrap treats a missing --bind source
> +    # as a fatal error. On NixOS, services.todesk creates it via StateDirectory.
> +    "--bind /var/lib/todesk /opt/todesk/config"

Explain the error msg if someone install the pkg w/o the service
