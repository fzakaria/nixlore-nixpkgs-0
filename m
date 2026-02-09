From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmcl: support wayland for game instances
Date: Mon, 09 Feb 2026 04:54:04 +0000
Message-ID: <488585.rc2780583543@nixpkgs.nixlore.dev>
In-Reply-To: <488585.rc2780545362@nixpkgs.nixlore.dev>
References: <488585@nixpkgs.nixlore.dev> <488585.rc2780545362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488585#discussion_r2780583543
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hm/hmcl/package.nix b/pkgs/by-name/hm/hmcl/package.nix
> @@ -188,6 +188,7 @@ stdenv.mkDerivation (finalAttrs: {
>          lib.makeBinPath (minecraftJdks ++ lib.optional stdenv.hostPlatform.isLinux xrandr)
>        }" \
>        --run 'cd $HOME' \
> +      --run 'if [ -n "$WAYLAND_DISPLAY" ]; then export JAVA_TOOL_OPTIONS="-Dorg.lwjgl.glfw.libname=${lib.getLib glfw3-minecraft}/lib/libglfw.so $JAVA_TOOL_OPTIONS"; fi' \

I've further simplified the wrapper by using --prefix JAVA_TOOL_OPTIONS unconditionally. Since glfw3-minecraft supports both Wayland and X11, this is cleaner and avoids shell conditional logic.
