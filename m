From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] szurubooru: replace pillow-avif-plugin, pyheif, heif-image-plugin with pillow-heif via patch
Date: Sat, 20 Sep 2025 00:26:01 +0000
Message-ID: <443257.rc2364900127@nixpkgs.nixlore.dev>
In-Reply-To: <443257.rc2364503556@nixpkgs.nixlore.dev>
References: <443257@nixpkgs.nixlore.dev> <443257.rc2364503556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443257#discussion_r2364900127
X-GitHub-Login: kuflierl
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

Yes, it is possible. But no, it isn't a good idea to do that. PR's are notorious for being rebased and github is also known to garbage collect these commits since they don't have any references anymore.

See here in https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#patches
> When adding patches in this manner you should be reasonably sure that the used URL is stable. Patches referencing open pull requests will change when the PR is updated and code forges (such as GitHub) usually garbage collect commits that are no longer reachable due to rebases/amends.
