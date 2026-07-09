From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citrix-workspace: pin EGL/GTK to X11 to fix Wayland startup segfault
Date: Thu, 09 Jul 2026 21:26:58 +0000
Message-ID: <540103.rc3554921482@nixpkgs.nixlore.dev>
In-Reply-To: <540103.patch.bce91d0f38a8@nixpkgs.nixlore.dev>
References: <540103@nixpkgs.nixlore.dev> <540103.patch.bce91d0f38a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540103#discussion_r3554921482
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/citrix-workspace/package.nix b/pkgs/by-name/ci/citrix-workspace/package.nix
> @@ -279,6 +279,13 @@ stdenv.mkDerivation rec {
> [...]
> +            # wfica is an X11 client (it runs under XWayland). On a Wayland
> +            # session Mesa's EGL loader otherwise auto-selects the Wayland
> +            # platform for wfica's startup OpenGL probe and segfaults in
> +            # wl_proxy_create_wrapper; pin the client to X11 (user-overridable).
> +            # See https://github.com/NixOS/nixpkgs/issues/540102
> +            "--set-default GDK_BACKEND x11"
> +            "--set-default EGL_PLATFORM x11"
>            ]

issue (blocking): forces entire application suite to X11, not just `wfica`

`wrapperArgs` is shared by every wrapped binary: `adapter`, `selfservice`, `util/configmgr`, `util/conncenter`, `util/ctx_rehash`, `util/ctxwebhelper`, `PrimaryAuthManager`, `ServiceRecord`, `AuthManagerDaemon`, plus `wfica` itself. Adding the `--set-default` overrides here pushes all of them onto XWayland, including the Wayland-native `selfservice` tray UI (blurry text under fractional scaling, lost native Wayland integration, etc).

The crash is specific to `wfica`'s OpenGL-profile probe hitting Mesa's EGL loader, so scope the overrides to that binary only. The file already has an `isWfica` predicate used for exactly this in `ldLibraryPath` above,  reuse it instead of a fresh string check.

```suggestion
          ]
          ++ lib.optionals (isWfica program) [
            # wfica is an X11 client (it runs under XWayland). On a Wayland
            # session Mesa's EGL loader otherwise auto-selects the Wayland
            # platform for wfica's startup OpenGL probe and segfaults in
            # wl_proxy_create_wrapper; pin the client to X11 (user-overridable).
            # See https://github.com/NixOS/nixpkgs/issues/540102
            "--set-default GDK_BACKEND x11"
            "--set-default EGL_PLATFORM x11"
          ]
```
