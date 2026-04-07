From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ovito: add wrapGAppsHook3 to nativeBuildInputs
Date: Tue, 07 Apr 2026 01:50:10 +0000
Message-ID: <507382.rc3042484104@nixpkgs.nixlore.dev>
In-Reply-To: <507382.patch.1e50738ad314@nixpkgs.nixlore.dev>
References: <507382@nixpkgs.nixlore.dev> <507382.patch.1e50738ad314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507382#discussion_r3042484104
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/ovito/package.nix b/pkgs/by-name/ov/ovito/package.nix
> @@ -40,6 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
>    nativeBuildInputs = [
>      cmake
>      qt6Packages.wrapQtAppsHook
> +    wrapGAppsHook3

`ovito` has been wrapped by `wrapQtAppsHook`, and directly importing `wrapGAppsHook3` will cause it to be wrapped again (with six binaries in `bin` finally), so here we need to disable `wrapGAppsHook3` and pass the parameters to `wrapQtAppsHook` manually.
