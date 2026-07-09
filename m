From: "stfl" <stfl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citrix-workspace: pin EGL/GTK to X11 to fix Wayland startup segfault
Date: Thu, 09 Jul 2026 22:34:23 +0000
Message-ID: <540103.rc3555233578@nixpkgs.nixlore.dev>
In-Reply-To: <540103.rc3554921482@nixpkgs.nixlore.dev>
References: <540103@nixpkgs.nixlore.dev> <540103.rc3554921482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540103#discussion_r3555233578
X-GitHub-Login: stfl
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

Thanks @khaneliman — both addressed in `bce91d0f`:

- Scoped the overrides with `++ lib.optionals (isWfica program) [ … ]`, reusing the existing `isWfica` predicate, so `selfservice` and the other UI/daemon binaries keep their native backend. Since the recipe wraps `opt/citrix-icaclient/wfica` in place, both the `wfica <file>.ica` launcher and the `wfica -IcaSessionAddr` session worker (spawned by `icasessionmgr`) still go through that wrapper, so the narrower scope doesn't affect the crash fix.
- Softened the "any Wayland + Mesa user is exposed" framing in the PR description and #540102 — thanks for the datapoint that Hyprland/Mesa doesn't always reproduce it.
