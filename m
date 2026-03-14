From: "c31io" <c31io@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatbox: enable native Wayland support
Date: Sat, 14 Mar 2026 14:37:56 +0000
Message-ID: <499464.rc2935359117@nixpkgs.nixlore.dev>
In-Reply-To: <499464.rc2932643439@nixpkgs.nixlore.dev>
References: <499464@nixpkgs.nixlore.dev> <499464.rc2932643439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499464#discussion_r2935359117
X-GitHub-Login: c31io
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

Sorry, I wasn't aware of that. It's fixed in #499835
