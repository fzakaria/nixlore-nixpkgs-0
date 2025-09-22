From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imgui: 1.91.4 -> 1.92.3
Date: Mon, 22 Sep 2025 17:16:22 +0000
Message-ID: <444588.rc2369501245@nixpkgs.nixlore.dev>
In-Reply-To: <444588.patch.6f44f6ce0b9e@nixpkgs.nixlore.dev>
References: <444588@nixpkgs.nixlore.dev> <444588.patch.6f44f6ce0b9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444588#discussion_r2369501245
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imgui/package.nix b/pkgs/by-name/im/imgui/package.nix
> @@ -84,15 +86,21 @@ stdenv.mkDerivation rec {
> [...]
> -  nativeBuildInputs = [ cmake ];
> +  nativeBuildInputs = [
> +    cmake
> +    xorg.libX11
> +    xorg.libXcursor
> +    xorg.libXrandr
> +    wayland
> +  ];

> For some reason it failed to build glfw without adding as native deps xorg and wayland, this was not needed before and I have no idea why.

Huh, `native` specifically, not `buildInputs`? For wayland it could be `wayland-scanner` maybe, but the rest are supposed to be... just libraries?

Could I ask you to to publish the build logs for the failing version please? A gist e.g.
