From: "antoineco" <antoineco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `$out/skills` vs `$out/share/$pname/skills`
Date: Mon, 03 Aug 2026 19:24:08 +0000
Message-ID: <547426.c5170769522@nixpkgs.nixlore.dev>
In-Reply-To: <547426@nixpkgs.nixlore.dev>
References: <547426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547426#issuecomment-5170769522
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in favor of `$out/share/skills/$pname` (as suggested by @h7x4 https://github.com/NixOS/nixpkgs/issues/547426#issuecomment-5146766995).

We already have `gsettings-schemas` in `share/gsettings-schemas/$pname`, for packages that ship such schemas (these paths are meant to land in the `XDG_DATA_DIRS` variable).
Let's try being consistent with that scheme?

**edit:** anecdotally it's even `$name` and not `$pname` for `gsettings-schemas`:
- `/nix/store/...-nautilus-50.2.2/share/gsettings-schemas/nautilus-50.2.2/glib-2.0/schemas/`
- `/nix/store/...-gnome-keyring-50.0/share/gsettings-schemas/gnome-keyring-50.0/glib-2.0/schemas/`
- `/nix/store/..-xdg-desktop-portal-gnome-50.0/share/gsettings-schemas/xdg-desktop-portal-gnome-50.0/glib-2.0/schemas/`
- etc.
