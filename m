From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland: use cmake build
Date: Thu, 04 Dec 2025 15:20:53 +0000
Message-ID: <467837.rc2589505666@nixpkgs.nixlore.dev>
In-Reply-To: <467837.rc2589481373@nixpkgs.nixlore.dev>
References: <467837@nixpkgs.nixlore.dev> <467837.rc2589481373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467837#discussion_r2589505666
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
> @@ -126,12 +128,13 @@ customStdenv.mkDerivation (finalAttrs: {
>    nativeBuildInputs = [
>      hyprwayland-scanner
>      makeWrapper
> +    cmake
> +    # meson + ninja for hyprland-protocols

Meson and ninja are used to build the hyprland-protocols git submodule, not hyprland itself, which is built by cmake. Should I rewrite the comment?
