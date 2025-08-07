From: "JeremyJedynak" <JeremyJedynak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openscad: OpenSCAD requires NixGL but fails to fully launch from .desktop entry on non-NixOS (Crostini/Wayland) without explicit environment variable injection
Date: Thu, 07 Aug 2025 19:06:36 +0000
Message-ID: <431627.c3165400975@nixpkgs.nixlore.dev>
In-Reply-To: <431627@nixpkgs.nixlore.dev>
References: <431627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431627#issuecomment-3165400975
X-GitHub-Login: JeremyJedynak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ... will not accept any assume-Wayland-unconditionally fixes. But also, it is wrong on systems with multiple currently-launched Wayland sessions (although this part could presumably be fixed by only setting if unset).

Those are both fair concerns. Having the wrapper only set either of the two variables when not already set would be a great way to implement the proposed solution, as both of the values are reasonable defaults when not already set.

**Conceptual example of the proposed solution, updated to only set either variable if not already set:
pkgs.openscad derivation modification**
```
{ lib, stdenv, qt, ... }: # 'qt' and other dependencies are included here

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

    # Wrapper script with conditional logic
    cat > "$out/bin/openscad-wrapper" <<'EOF'
      #!/usr/bin/env bash
      # Set variables only if they are not already set
      if [ -z "$WAYLAND_DISPLAY" ]; then
        export WAYLAND_DISPLAY="wayland-0"
      fi
      if [ -z "$XDG_RUNTIME_DIR" ]; then
        export XDG_RUNTIME_DIR="/run/user/$UID"
      fi
      # Execute the openscad binary, passing all arguments
      exec "$out/bin/.openscad-wrapped" "$@"
    EOF

    # Make the wrapper script executable
    chmod +x "$out/bin/openscad-wrapper"

    # Wrap the binary to use the wrapper script
    wrapProgram "$out/bin/openscad" \
      --prefix PATH : "$out/bin" # Ensure the wrapper is in the PATH
  '';

  meta = {
    # ...
  };
}

```
