From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] szurubooru: replace pillow-avif-plugin, pyheif, heif-image-plugin with pillow-heif via patch
Date: Fri, 19 Sep 2025 20:50:40 +0000
Message-ID: <443257.rc2364503556@nixpkgs.nixlore.dev>
In-Reply-To: <443257.patch.84fc521b04a2@nixpkgs.nixlore.dev>
References: <443257@nixpkgs.nixlore.dev> <443257.patch.84fc521b04a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443257#discussion_r2364503556
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/szurubooru/server.nix b/pkgs/servers/web-apps/szurubooru/server.nix
> @@ -50,18 +46,20 @@ python.pkgs.buildPythonApplication {
>  
>    src = "${src}/server";
>  
> +  patches = [
> +    ./001-server-pillow-heif.patch

Can't we use `fetchpatch` with https://github.com/rr-/szurubooru/pull/751 (and specify `includes`)?
