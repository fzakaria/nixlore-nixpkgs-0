From: "JeremyJedynak" <JeremyJedynak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openscad: OpenSCAD requires NixGL but fails to fully launch from .desktop entry on non-NixOS (Crostini/Wayland) without explicit environment variable injection
Date: Thu, 07 Aug 2025 19:15:48 +0000
Message-ID: <431627.c3165427507@nixpkgs.nixlore.dev>
In-Reply-To: <431627@nixpkgs.nixlore.dev>
References: <431627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431627#issuecomment-3165427507
X-GitHub-Login: JeremyJedynak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up regarding the comment regarding the first quoted section:

You are right that nixGLIntel openscad gets the same XDG_RUNTIME_DIR and WAYLAND_DISPLAY values either way. The core issue wasn't the values themselves, but the source of those values.

- **Conflict-Causing Method**: When we added WAYLAND_DISPLAY and XDG_RUNTIME_DIR to cros-garcon.service.d/override.conf, it caused a conflict. We believe that nixGL's Wayland compositor (sommelier) already provides these variables, and nixGL itself broke when they were duplicated or set in a different order by cros-garcon.

- **Working Method**: The openscad-launcher script worked because it was executed in a shell environment after cros-garcon's conflicting setup. The script then correctly and explicitly set the variables before executing nixGLIntel. This isolated the variable injection from the rest of cros-garcon's environment.

Its not that the variables are "un-set" but that nixGL's launch environment is not correctly inheriting them from the compositor via cros-garcon.

Your suggestion to "only set if unset" (within the nixGL's ultimate launch environment) would be a good solution.
