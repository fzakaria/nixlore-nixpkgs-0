From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] various: use stdenv.mkDerivation instead of qt5.mkDerivation
Date: Sat, 31 Jan 2026 09:00:45 +0000
Message-ID: <483875.rc2749231420@nixpkgs.nixlore.dev>
In-Reply-To: <483875.patch.6c99841ac165@nixpkgs.nixlore.dev>
References: <483875@nixpkgs.nixlore.dev> <483875.patch.6c99841ac165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483875#discussion_r2749231420
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/search/recoll/default.nix b/pkgs/applications/search/recoll/default.nix
> @@ -124,6 +124,7 @@ mkDerivation rec {
>    ++ lib.optionals withGui [
>      qtbase
>      qttools
> +    wrapQtAppsHook

You accidentally moved this to `lib.optionals withGui` list, can you put it in the above to fix the build?
