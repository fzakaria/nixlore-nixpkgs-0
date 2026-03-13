From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatbox: enable native Wayland support
Date: Fri, 13 Mar 2026 17:12:34 +0000
Message-ID: <499464.rc2932643439@nixpkgs.nixlore.dev>
In-Reply-To: <499464@nixpkgs.nixlore.dev>
References: <499464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499464#discussion_r2932643439
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chatbox/package.nix b/pkgs/by-name/ch/chatbox/package.nix
> @@ -14,10 +14,19 @@ let
> [...]
>  
>    appimageContents = appimageTools.extract { inherit pname version src; };
> +
> +  # Custom runScript to enable native Wayland support
> +  runScript = writeScript "chatbox-run" ''
> +    #!/bin/sh
> +    export ELECTRON_OZONE_PLATFORM_HINT=auto
> +    exec appimage-exec.sh -w ${appimageContents} -- --enable-features=UseOzonePlatform,WaylandWindowDecorations --ozone-platform-hint=auto "$@"

Shouldn't this be conditionally locked behind `NIXOS_OZONE_WL`?
