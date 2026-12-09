From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jagex-launcher: Creates `~/settings.json`
Date: Wed, 09 Dec 2026 16:50:36 +0000
Message-ID: <599852.c7558872562@nixpkgs.nixlore.dev>
In-Reply-To: <599852@nixpkgs.nixlore.dev>
References: <599852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599852#issuecomment-7558872562
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bingo! That explains it. :)

It was the shim. I also looked into your config files and you probably removed the module and never deleted the shim manually.

`jagex-launcher` checks if there is something already in that location, and only tries to download its own runelite if nothing is there. So it should download its own AppImage and stop leaving the `settings.json` in `~` now.

Regarding still being logged in, the launcher keeps its login as session cookies in Electron's userData folder (`~/.config/Jagex Launcher/Partitions/auth/`), not in `/tmp/appimage_extracted_*`, so removing `~/.local/share/Jagex Launcher` only removes the installed games and doesn't log you out.

> But I'm not sure what you mean by cd ${cfg.runelitePackage} - there's no such setting in current master.

That's in my NUR module. In yours it differs, so it would be `cfg.runelite.package`. The idea is to start RuneLite from a read-only folder (the Nix store), so it falls back to `~/.runelite/launcher/settings.json` (upstream behavior). Since you removed the module, it doesn't matter anymore.

> "Avoid attempting to create a mimeapps.list file in the Nix store, ideally by pointing Electron to the relevant XDG directory"

At every start the launcher registers itself as the rshub:// handler, which updates `~/.config/mimeapps.list`. It is already the right XDG folder. It ends up in the store because your `~/.config/mimeapps.list` is a home-manager managed symlink.
So for that setup home-manager should declare the handler, while on a normal setup it should work just fine.

> "Fix RuneLite so that it respects XDG directories"

I looked into this and upstream already declined that in [runelite/runelite#7940](https://github.com/runelite/runelite/issues/7940) and [runelite/launcher#91](https://github.com/runelite/launcher/issues/91), so I'm not sure we should patch our way into this. We would split behavior and increase the chances of issue reports here or upstream, like what happened with the shim usage.

I'd propose an upstream PR fixing this behavior so that it always uses `~/.runelite/launcher/` when `APPIMAGE` is set, which fixes the default `jagex-launcher` setup. For nixpkgs `runelite` (run directly or through a shim) I have a patch ready that always uses `~/.runelite/launcher/`.

> "Maybe figure out how to clean up after a previous launcher installation?"

The leftovers were from the module, and AFAIK it can't clean up after itself, and the package shouldn't touch `~`. Probably worth a note that removing the module leaves the shim behind.

> "Create an overlay to change the working directory to somewhere more appropriate for RuneLite's settings.json"

An overlay can't fix it for the AppImage, since runelite's own launcher always switches into its own folder no matter where it's started from. The upstream PR plus the nixpkgs `runelite` patch should fix this instead.
