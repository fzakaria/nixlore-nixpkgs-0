From: "JeremyJedynak" <JeremyJedynak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openscad: OpenSCAD requires NixGL but fails to fully launch from .desktop entry on non-NixOS (Crostini/Wayland) without explicit environment variable injection
Date: Thu, 07 Aug 2025 17:42:24 +0000
Message-ID: <431627.c3165165642@nixpkgs.nixlore.dev>
In-Reply-To: <431627@nixpkgs.nixlore.dev>
References: <431627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431627#issuecomment-3165165642
X-GitHub-Login: JeremyJedynak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wait, why doesn't the environment you set up have XDG_RUNTIME_DIR? Neither it nor WAYLAND_DISPLAY are guessable by the wrapper if the setup is exotic (and a non-exotic setup will have them already)

The environment set up by cros-garcon (Crostini's daemon for app integration) is the component that is missing these variables. cros-garcon's default execution environment, when launching a program from a .desktop file, does not include XDG_RUNTIME_DIR and WAYLAND_DISPLAY, even though these variables are present and correct in an interactive shell session.

Here's a further breakdown of the issue and proposed solution:

- **Initial Problem**: The default Exec=openscad command (without any wrapper) would fail immediately upon launch from the icon.

- **Failed Fix**: We initially tried to resolve this by adding WAYLAND_DISPLAY and XDG_RUNTIME_DIR to cros-garcon.service via a systemd override. While this correctly set the variables, it caused a critical regression where nixGLIntel itself would fail to launch from the command line, likely due to a conflict with sommelier (the Crostini Wayland compositor).

- **Working Solution**: The final, successful workaround was to remove the explicit environment variables from cros-garcon.service and instead inject them directly into a custom launcher script. This script, **openscad-launcher**, sets export WAYLAND_DISPLAY=wayland-0 and export XDG_RUNTIME_DIR=/run/user/1000 just before it executes nixGLIntel openscad.

A standard Exec= command in a .desktop file is not receiving a fully formed graphical environment from cros-garcon, which requires us to manually create a wrapper to provide those variables.

This environmental problem could be addressed in the package definition by modifying the derivation to use lib.wrapProgram to explicitly inject the WAYLAND_DISPLAY and XDG_RUNTIME_DIR variables.

This would **make the OpenSCAD package self-sufficient** and ensure that it works reliably on Wayland-based systems like Crostini without requiring a separate launcher script or manual intervention from the user.

**Conceptual example of the proposed solution:**
**pkgs.openscad derivation modification**
```
{ lib, stdenv, qt, ... }: # qt and other dependencies are included here

stdenv.mkDerivation rec {
  pname = "openscad";
  version = "...";
  src = ...;

  buildInputs = [
    # ... other dependencies ...
    qt
  ];

  postInstall = ''
    # The original postInstall hook would go here (if it exists)
    # ${oldAttrs.postInstall or ""}

    # CRITICAL ADDITION:
    # Use wrapProgram to inject the Wayland environment variables into the
    # openscad executable. This ensures that the app can connect to the
    # display server when launched.
    wrapProgram $out/bin/openscad \
      --set WAYLAND_DISPLAY wayland-0 \
      --set XDG_RUNTIME_DIR "/run/user/$UID"
  '';

  meta = {
    # ...
  };
}
```

Below are the full contents of the custom launcher and custom desktop entry files, that might also be helpful.

**Custom launcher:**
**~/.nix-profile/bin/openscad-launcher**
```
#!/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash
export WAYLAND_DISPLAY=wayland-0
export XDG_RUNTIME_DIR=/run/user/1000
exec /nix/store/2xrpm71x537fmhgbwx56zggmspmj01xx-nixGLIntel/bin/nixGLIntel openscad "$@"
```
**Custom desktop entry:** (to call custom launcher) 
**~/.local/share/applications/openscad-nixgl.desktop**
```
[Desktop Entry]
Version=1.0
Type=Application
Name=OpenSCAD (NixGL)
Exec=/nix/store/nsvymb0g0jy1pqbc6vdmz7khgi20277c-openscad-launcher/bin/openscad-launcher %U
Icon=openscad
GenericName=3D CAD Modeller
Comment=The Open Source Solid 3D CAD Modeller with NixGL
Categories=Graphics;3DGraphics;CAD;
Terminal=false
StartupNotify=true
```
