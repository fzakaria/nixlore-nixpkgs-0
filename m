From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luarocks-packages.csv: constrain several packages to lua 5.1 version
Date: Tue, 13 Jan 2026 14:52:43 +0000
Message-ID: <479690.rc2686774780@nixpkgs.nixlore.dev>
In-Reply-To: <479690.rc2686653697@nixpkgs.nixlore.dev>
References: <479690@nixpkgs.nixlore.dev> <479690.rc2686653697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479690#discussion_r2686774780
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
> @@ -1081,17 +1081,17 @@ final: prev: {
> [...]
>          }).outPath;
>        src = fetchFromGitHub {
>          owner = "kmarius";
>          repo = "jsregexp";
> -        rev = "v0.0.7";
> -        hash = "sha256-aXRGmo6w7jgKlR2BwKhbFGHC0mOTwHfYsh+lvqNuFtQ=";
> +        rev = "v0.1.0";
> +        hash = "sha256-xSj51if6O+GjFZ7B7t8jLJIImsseyFHQj+HJ27Tpz88=";

Yep, the current version's[^1] rockspec points to an unpinned SCM source, so luarocks fetches the source for a newer version that has dependencies which aren't listed in the rockspec.

TL;DR: teal-language-server builds, but is unusable.

[^1]: the version in nixpkgs
