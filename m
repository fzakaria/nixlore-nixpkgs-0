From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk3: fall back to packaged schemas for internal settings
Date: Wed, 09 Sep 2026 16:50:08 +0000
Message-ID: <507455.c5605519375@nixpkgs.nixlore.dev>
In-Reply-To: <507455@nixpkgs.nixlore.dev>
References: <507455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507455#issuecomment-5605519375
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why does this only apply to GTK 3 apps? What about GTK 4? Was this tested with GTK 4? Is there any specific reason the logic differs between GTK 3 and GTK 4?

This PR is GTK 3 only because the crashes I have experienced with different apps, the linked issues and PRs, and the original PR this is based on are all specific to GTK 3.

It seems GTK 4 uses renamed schemas such as `org.gtk.gtk4.Settings.FileChooser`. I have found these references:
- https://github.com/NixOS/nixpkgs/issues/228770
- https://github.com/NixOS/nixpkgs/pull/228780
- https://github.com/NixOS/nixpkgs/pull/366578
- https://github.com/NixOS/nixpkgs/pull/204207
- https://github.com/NixOS/nixpkgs/pull/183607
- https://github.com/NixOS/nixpkgs/pull/200179#issuecomment-1335675057
- https://discourse.nixos.org/t/which-package-includes-org-gtk-gtk4-settings-filechooser/38063

So the underlying problem does not seem specific to GTK 3 and GTK 4 might need a similar change.

> What about non-GTK apps and services using gschemas?

The helper itself is not GTK specific. It is already used by `evolution-data-server`, `evolution-ews`, `libnma` and `libproxy`. This PR leaves those four consumers unchanged.

> Was this already tested under GNOME and GTK3-ecosystem DEs like XGCE?

The runtime environment should only matter through `g_settings_schema_source_get_default()`. I have tested this change both with a custom `XDG_DATA_DIRS`[^1], which works through the normal path, and with deliberately stripped `XDG_DATA_DIRS`, where the search falls back to the hardcoded directory without crashing.

[^1]: `xdg.systemDirs.data = [ "${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}" ]` effectively makes the PR redundant / no-op for that environment
