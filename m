From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmcl: support wayland for game instances
Date: Mon, 09 Feb 2026 04:35:27 +0000
Message-ID: <488585.rc2780545362@nixpkgs.nixlore.dev>
In-Reply-To: <488585.patch.f0cbdac3ab0f@nixpkgs.nixlore.dev>
References: <488585@nixpkgs.nixlore.dev> <488585.patch.f0cbdac3ab0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488585#discussion_r2780545362
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hm/hmcl/package.nix b/pkgs/by-name/hm/hmcl/package.nix
> @@ -188,6 +188,7 @@ stdenv.mkDerivation (finalAttrs: {
>          lib.makeBinPath (minecraftJdks ++ lib.optional stdenv.hostPlatform.isLinux xrandr)
>        }" \
>        --run 'cd $HOME' \
> +      --run 'if [ -n "$WAYLAND_DISPLAY" ]; then export JAVA_TOOL_OPTIONS="-Dorg.lwjgl.glfw.libname=${lib.getLib glfw3-minecraft}/lib/libglfw.so $JAVA_TOOL_OPTIONS"; fi' \

```suggestion
      --prefix JAVA_TOOL_OPTIONS " " "-Dorg.lwjgl.glfw.libname=${lib.getLib glfw3-minecraft}/lib/libglfw.so" \
```
Should we check for `WAYLAND_DISPLAY` here?
