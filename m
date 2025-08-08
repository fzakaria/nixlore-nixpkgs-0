From: "JeremyJedynak" <JeremyJedynak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openscad: OpenSCAD requires NixGL but fails to fully launch from .desktop entry on non-NixOS (Crostini/Wayland) without explicit environment variable injection
Date: Fri, 08 Aug 2025 02:39:41 +0000
Message-ID: <431627.c3166385046@nixpkgs.nixlore.dev>
In-Reply-To: <431627@nixpkgs.nixlore.dev>
References: <431627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431627#issuecomment-3166385046
X-GitHub-Login: JeremyJedynak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the environment information from the log.

### **Updated ~/home.nix:**
```
{ config, pkgs, ... }:

let
  openscadLauncher = pkgs.writeShellScriptBin "openscad-launcher" ''
    #!/usr/bin/env sh
    LOG_FILE="$HOME/openscad-launcher.log"
    echo "--- OpenSCAD Launcher Script Started ---" > "$LOG_FILE"
    echo "Timestamp: $(date)" >> "$LOG_FILE"
    echo "User: $(whoami)" >> "$LOG_FILE"
    echo "Home: $HOME" >> "$LOG_FILE"
    echo "--- Environment Variables (env command) ---" >> "$LOG_FILE"
    env >> "$LOG_FILE"
    echo "--- End of Log ---" >> "$LOG_FILE"

    # Export necessary variables
    export WAYLAND_DISPLAY=wayland-0
    export XDG_RUNTIME_DIR=/run/user/1000

    # Execute OpenSCAD with the NixGL wrapper
    exec ${pkgs.nixgl.nixGLIntel}/bin/nixGLIntel openscad "$@"
  '';

in
{
  home.username = "user_redacted";
  home.homeDirectory = "/home/user_redacted";
  home.stateVersion = "24.11";

  home.packages = [
    ...
    pkgs.nixgl.nixGLIntel
    pkgs.openscad
    pkgs.gimp
    pkgs.inkscape

    openscadLauncher
  ];

  home.file = {
    # Custom Desktop Entry for OpenSCAD
    ".local/share/applications/openscad-nixgl.desktop".text = ''
      [Desktop Entry]
      Version=1.0
      Type=Application
      Name=OpenSCAD (NixGL)
      Exec=${openscadLauncher}/bin/openscad-launcher %U
      Icon=openscad
      GenericName=3D CAD Modeller
      Comment=The Open Source Solid 3D CAD Modeller with NixGL
      Categories=Graphics;3DGraphics;CAD;
      Terminal=false
      StartupNotify=true
    '';
  };

  xdg.enable = true;
  home.sessionVariables = {};
  programs.home-manager.enable = true;
}
```

### **Log file results:**
**grep -i wayland openscad-launcher.log**
```
XDG_SESSION_TYPE=wayland
WAYLAND_DISPLAY_LOW_DENSITY=wayland-1
WAYLAND_DISPLAY=wayland-0
```

**grep -i xdg openscad-launcher.log**
```
XDG_DATA_HOME=/home/user_redacted/.local/share
XDG_CONFIG_HOME=/home/user_redacted/.config
XDG_SESSION_TYPE=wayland
XDG_CURRENT_DESKTOP=X-Generic
XDG_CACHE_HOME=/home/user_redacted/.cache
XDG_STATE_HOME=/home/user_redacted/.local/state
XDG_RUNTIME_DIR=/run/user/1000
XDG_DATA_DIRS=/home/user_redacted/.nix-profile/share:/usr/local/share:/usr/share
```

My bug report was from our observations and debugging from last month, so we decided to run the following after generating the log information above, which might be more helpful:

### **Demonstration of Failure:**
**nix-shell -p openscad --run "openscad"**
- [Image of the dialog box](https://justpaste.it/av37p) that appears via the **default launcher**. Note that the title bar is missing from the dialog box here but is present in the demonstration of success. The UI disappears after selecting New.
- Terminal window messages: (last message repeats after UI disappearance until process canceled)
```
qt.qpa.wayland: EGL not available
qt.qpa.wayland: Ignoring unexpected wl_surface.enter received for output with id: 7 screen name: "Screen5" screen model: "unknown" This is most likely a bug in the compositor.
QOpenGLWidget: Failed to create context
QOpenGLWidget: Failed to create context
qt.qpa.backingstore: composeAndFlush: QOpenGLContext creation failed
qt.qpa.backingstore: composeAndFlush: makeCurrent() failed
qt.qpa.backingstore: composeAndFlush: makeCurrent() failed
qt.qpa.backingstore: composeAndFlush: makeCurrent() failed
qt.qpa.backingstore: composeAndFlush: makeCurrent() failed
qt.qpa.backingstore: composeAndFlush: makeCurrent() failed
qt.qpa.backingstore: composeAndFlush: makeCurrent() failed
^C
```

### **Demonstration of Success:**
**nix shell github:NixOS/nixpkgs/nixos-unstable#openscad github:nix-community/nixGL/main#nixGLIntel --command nixGLIntel openscad**
- [Image of the dialog box](https://justpaste.it/hvw45) that appears via the **default launcher when NixGL wrapped**. Note that the title bar is present in the dialog box here but is missing in the demonstration of failure. Also at the link is an image of the main window that successfully appears upon selecting New.
- Terminal window messages:
```
evaluation warning: `mesa.drivers` is deprecated, use `mesa` instead
evaluation warning: `mesa.drivers` is deprecated, use `mesa` instead
qt.qpa.wayland: Ignoring unexpected wl_surface.enter received for output with id: 7 screen name: "Screen5" screen model: "unknown" This is most likely a bug in the compositor.
qt.qpa.wayland: Ignoring unexpected wl_surface.enter received for output with id: 7 screen name: "Screen5" screen model: "unknown" This is most likely a bug in the compositor.
qt.qpa.wayland: Ignoring unexpected wl_surface.enter received for output with id: 7 screen name: "Screen5" screen model: "unknown" This is most likely a bug in the compositor.
```

### **Conceptual example of the proposed solution, updated to conditionally NixGL wrap only**
Given the successful command above, it appears that the only bug might be the lack of NixGL wrapping and that the environment variables are not a contributing factor despite what we encountered when debugging this last month. 

Below is an updated proposed fix to conditionally wrap the application with nixGL only for non-NixOS Linux users:

**nixpkgs/pkgs/applications/graphics/openscad/default.nix**
```
{ lib, stdenv, openscad-unwrapped, nixgl, ... }: # Add nixgl to scope

stdenv.mkDerivation {
  # ... existing package attributes (pname, version, src, etc.)

  # Conditionally add nixGL as a dependency for the build process.
  nativeBuildInputs = [ /* ... other build inputs ... */ ]
    ++ lib.optionals (stdenv.isLinux && !stdenv.isNixOS) [ nixgl.nixGLIntel ];

  # Conditionally run a script after installation to wrap the executable.
  postInstall = lib.optionalString (stdenv.isLinux && !stdenv.isNixOS) ''
    wrapProgram $out/bin/openscad \
      --prefix PATH : ${lib.makeBinPath [ nixgl.nixGLIntel ]}
  '';

  # ... rest of the existing derivation
}

```
