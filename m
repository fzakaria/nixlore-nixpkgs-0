From: "OptimoSupreme" <OptimoSupreme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-control-center: depend on gdm for the org.gnome.login-screen schema
Date: Wed, 09 Sep 2026 02:06:40 +0000
Message-ID: <561427.c5594672989@nixpkgs.nixlore.dev>
In-Reply-To: <561427@nixpkgs.nixlore.dev>
References: <561427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561427#issuecomment-5594672989
X-GitHub-Login: OptimoSupreme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. GNOME Shell's wrapper does carry the schema (its process has `…-gdm-50.2/share/gsettings-schemas/gdm-50.2` in `XDG_DATA_DIRS`), but that never reaches Settings: `org.gnome.Settings.desktop` is `DBusActivatable=true`, so the Shell starts it through D-Bus activation and it runs as `dbus-:1.1-org.gnome.Settings@1.service` under the user manager (parent PID is `systemd --user`), with the manager's environment plus its own wrapper's prefixes rather than the Shell's. Checked on 26.05 by reading `/proc/<pid>/environ` and the cgroup of a Settings started from the Shell: mutter's entries from the g-c-c wrapper are there, gdm's is not.

Moved the fix to the package as suggested: `gdm` in `buildInputs`, so the glib hook wraps its schema directory like it does for gtk3 and mutter. The wrapper now carries the directory and the Users panel maps gdm's `gschemas.compiled` even with every gdm entry removed from the session's `XDG_DATA_DIRS`, which the unpatched build does not. Happy to switch to an explicit `--prefix XDG_DATA_DIRS` in `preFixup` if you'd rather not have gdm as a build input.

Closure of `gnome-control-center` grows by about 22 MB / 10 paths (gdm, xorg-server, plymouth and their deps), on 1.95 GB.

(Disclosure: this reply was drafted with Claude Code (Claude Fable 5.1) and reviewed by me.)
