From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dyalog: 19.0.50027 -> 20.0.52753
Date: Sun, 14 Dec 2025 13:10:01 +0000
Message-ID: <469934.rc2617072929@nixpkgs.nixlore.dev>
In-Reply-To: <469934.patch.40cb45d465d9@nixpkgs.nixlore.dev>
References: <469934@nixpkgs.nixlore.dev> <469934.patch.40cb45d465d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469934#discussion_r2617072929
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

Do we need to link this here? It would only ever show up as part of the error on aarch64 where we can't even use it.
