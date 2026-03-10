From: "puetzk" <puetzk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.qtmultimedia: patch for pipewire and other
Date: Tue, 10 Mar 2026 05:34:50 +0000
Message-ID: <490318.rc2909450853@nixpkgs.nixlore.dev>
In-Reply-To: <490318.patch.c42f9c782f04@nixpkgs.nixlore.dev>
References: <490318@nixpkgs.nixlore.dev> <490318.patch.c42f9c782f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490318#discussion_r2909450853
X-GitHub-Login: puetzk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix b/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
> @@ -67,6 +74,22 @@ qtModule {
> [...]
> +      --add-needed "libva.so.2" \
> +      --add-needed "libva-drm.so.2" \
> +      --add-needed "libva-x11.so.2" \
> +      --add-needed "libssl.so"
> +  '';
> +
>    cmakeFlags = [
>      "-DENABLE_DYNAMIC_RESOLVE_VAAPI_SYMBOLS=0"

At least part of what's going wrong here seems to be that this `ENABLE_DYNAMIC_RESOLVE_VAAPI_SYMBOLS=0` doesn't exist after Qt 6.9 (specifically after https://github.com/qt/qtmultimedia/commit/d0a1eaa13d94fee4a4e0a635d9ce9ee58c38f2e5)

At least at that time, you decided it was OK to link to libva.so.2 directly (which is what that define accomplished, it made the qtmultimediaplugin link to libva, which then (at least per the discussion at https://github.com/NixOS/nixpkgs/pull/271922#discussion_r1413200318) handled loading the x11, drm, etc backends in its own (impure) fashion)
