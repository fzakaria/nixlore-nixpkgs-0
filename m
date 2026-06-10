From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/polkit: modernize, make pkexec wrapper opt-in
Date: Wed, 10 Jun 2026 20:28:26 +0000
Message-ID: <530106.rc3391307629@nixpkgs.nixlore.dev>
In-Reply-To: <530106.patch.861d61d3a8ba@nixpkgs.nixlore.dev>
References: <530106@nixpkgs.nixlore.dev> <530106.patch.861d61d3a8ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530106#discussion_r3391307629
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -146,7 +146,17 @@ in
> [...]
> +      # pkexec requires setting values of at least ` XDG_RUNTIME_DIR` and
> +      # WAYLAND_DISPLAY` and these values are not sourced automatically
> +      # on wayland-only sessions this can only be handled manually,
> +      # AFAIK, like so: # ` env XDG_RUNTIME_DIR=$XDG_RUNTIME_DIR
> +      # WAYLAND_DISPLAY=$WAYLAND_DISPLAY pkexec $args` xwayland is the default,
> +      # and a wayland-only session is an opt-in # therefore, if the user has
> +      # opted out of xwayland, let the user explicitly handle this
> +      enablePkexecWrapper = lib.mkDefault cfg.xwayland.enable;

The reasoning here is surprising. `pkexec` persists very few environment variables (list at https://github.com/polkit-org/polkit/blob/6690bcdc43576969e57392c32abd1c3e4e2fb1c5/src/programs/pkexec.c#L490-L520), and the display things even are opt-in and discouraged.

From the man page:

> The environment that PROGRAM will run it, will be set to a minimal known and safe environment in order to avoid injecting code through LD_LIBRARY_PATH or similar mechanisms. In addition the PKEXEC_UID environment variable is set to the user id of the process invoking pkexec. As a result, pkexec will not by default allow you to run X11 applications as another user since the $DISPLAY and $XAUTHORITY environment variables are not set. These two variables will be retained if the org.freedesktop.policykit.exec.allow_gui annotation on an action is set to a nonempty value; this is discouraged, though, and should only be used for legacy programs.

I currently don't have suid pkexec on my system to test, but from comparing against man page this sounds wrong.
