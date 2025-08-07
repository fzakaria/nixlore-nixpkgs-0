From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openscad: OpenSCAD requires NixGL but fails to fully launch from .desktop entry on non-NixOS (Crostini/Wayland) without explicit environment variable injection
Date: Thu, 07 Aug 2025 18:11:41 +0000
Message-ID: <431627.c3165241733@nixpkgs.nixlore.dev>
In-Reply-To: <431627@nixpkgs.nixlore.dev>
References: <431627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431627#issuecomment-3165241733
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Failed Fix: We initially tried to resolve this by adding WAYLAND_DISPLAY and XDG_RUNTIME_DIR to cros-garcon.service via a systemd override. While this correctly set the variables, it caused a critical regression where nixGLIntel itself would fail to launch from the command line, likely due to a conflict with sommelier (the Crostini Wayland compositor).
>
>Working Solution: The final, successful workaround was to remove the explicit environment variables from cros-garcon.service and instead inject them directly into a custom launcher script. This script, openscad-launcher, sets export WAYLAND_DISPLAY=wayland-0 and export XDG_RUNTIME_DIR=/run/user/1000 just before it executes nixGLIntel openscad.

This makes absolutely no sense to me. You are saying that `nixGLIntel openscad` gets the same XDG_RUNTIME_DIR and WAYLAND_DISPLAY values either way.

(in OpenSCAD package)
> export WAYLAND_DISPLAY=wayland-0

This is wrong in multiple ways. To begin with, I am using it on a non-Wayland system and will not accept any assume-Wayland-unconditionally fixes. But also, it is wrong on systems with multiple currently-launched Wayland sessions (although this part could presumably be fixed by only setting if unset).
