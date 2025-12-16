From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dyalog: 19.0.50027 -> 20.0.52753
Date: Tue, 16 Dec 2025 14:48:32 +0000
Message-ID: <469934.rc2623592062@nixpkgs.nixlore.dev>
In-Reply-To: <469934.rc2617072929@nixpkgs.nixlore.dev>
References: <469934@nixpkgs.nixlore.dev> <469934.rc2617072929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469934#discussion_r2623592062
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dy/dyalog/package.nix b/pkgs/by-name/dy/dyalog/package.nix
> @@ -49,18 +49,50 @@ let
> [...]
>    '';
> +
> +  inherit (stdenv.hostPlatform) system isAarch;
> +
> +  htmlRendererNotOnAarch = ''
> +    The HTMLRenderer is not currently supported on ${system}.
> +    https://docs.dyalog.com/20.0/release-notes/announcements/#new-linux-platform
> +    See HTMLRenderer User Guide on https://www.dyalog.com/documentation_200.htm#TOOLS for more.

If you want to keep it, you can, but maybe change the link to https://docs.dyalog.com/20.0/files/HTMLRenderer_User_Guide.pdf, which is the actual URL.
Still, why should this be part of the aarch64-only warning.
Should it not just be a normal comment?
