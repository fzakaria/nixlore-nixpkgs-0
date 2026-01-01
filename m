From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginxModules.vod: fix build on gcc 15; cleanup
Date: Thu, 01 Jan 2026 21:59:30 +0000
Message-ID: <476041.rc2656633798@nixpkgs.nixlore.dev>
In-Reply-To: <476041.patch.1e8a2bf1b806@nixpkgs.nixlore.dev>
References: <476041@nixpkgs.nixlore.dev> <476041.patch.1e8a2bf1b806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476041#discussion_r2656633798
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
> @@ -996,16 +997,18 @@ let
> [...]
> -        postFetch = ''
> -          substituteInPlace $out/vod/media_set.h \
> -            --replace "MAX_CLIPS (128)" "MAX_CLIPS (1024)"
> -          substituteInPlace $out/vod/subtitle/dfxp_format.c \
> +        src = fetchFromGitHub {
> +          owner = "kaltura";
> +          repo = "nginx-vod-module";
> +          tag = "1.33";

no version attribute?
