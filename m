From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jagex-launcher: Creates `~/settings.json`
Date: Wed, 09 Dec 2026 17:21:21 +0000
Message-ID: <599852.c7559759896@nixpkgs.nixlore.dev>
In-Reply-To: <599852@nixpkgs.nixlore.dev>
References: <599852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599852#issuecomment-7559759896
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bingo! That explains it. :)
> 
> It was the shim. I also looked into your config files and you probably removed the module and never deleted the shim manually.
> 
> `jagex-launcher` checks if there is something already in that location, and only tries to download its own runelite if nothing is there. So it should download its own AppImage and stop leaving the `settings.json` in `~` now.
> 
> Regarding still being logged in, the launcher keeps its login as session cookies in Electron's userData folder (`~/.config/Jagex Launcher/Partitions/auth/`), not in `/tmp/appimage_extracted_*`, so removing `~/.local/share/Jagex Launcher` only removes the installed games and doesn't log you out.

Bingissimo! A quick `fd --hidden --type=d jagex ~` and `fd --hidden --type=d runelite ~` found more directories. `rm -rf ~/.local/share/Jagex\ Launcher ~/.runelite/jagexcache ~/.config/Jagex\ Launcher ~/.runelite` got rid of the cached authentication. But now the launcher doesn't find RuneLite, even though `environment.systemPackages` has both `jagex-launcher` and `runelite`, and both are on `$PATH` when running the launcher. Is the launcher meant to use the Nixpkgs runelite, or should it use the one it downloads when clicking "play now"?

**Update:** Logging out and back in again fixed this issue, and I can configure RuneLite now. But the launcher does not run `runelite` when clicking "play now". Rebooting did not help.

> > "Avoid attempting to create a mimeapps.list file in the Nix store, ideally by pointing Electron to the relevant XDG directory"
> 
> At every start the launcher registers itself as the rshub:// handler, which updates `~/.config/mimeapps.list`. It is already the right XDG folder. It ends up in the store because your `~/.config/mimeapps.list` is a home-manager managed symlink. So for that setup home-manager should declare the handler, while on a normal setup it should work just fine.

Great! I can work out the HM config and add it here. Do you think it makes sense to add it to a comment on the long description of the launcher, for other users who manage their `~/.config/mimeapps.list`?

**Update:** It looks like [setting up the handler](https://gitlab.com/engmark/root/-/merge_requests/1481/diffs) does not prevent the warning from occurring. Either it tries to apply the change unconditionally, or I failed to set it up correctly.

> > "Fix RuneLite so that it respects XDG directories"
> 
> I looked into this and upstream already declined that in [runelite/runelite#7940](https://github.com/runelite/runelite/issues/7940) and [runelite/launcher#91](https://github.com/runelite/launcher/issues/91), so I'm not sure we should patch our way into this. We would split behavior and increase the chances of issue reports here or upstream, like what happened with the shim usage.

Fair enough, if it defaults to `~/.runelite` that's already much better than just `~`.

> > "Maybe figure out how to clean up after a previous launcher installation?"
> 
> The leftovers were from the module, and AFAIK it can't clean up after itself, and the package shouldn't touch `~`. Probably worth a note that removing the module leaves the shim behind.

Oh, I meant a manual process, like the `rm` above.
 
> > "Create an overlay to change the working directory to somewhere more appropriate for RuneLite's settings.json"
> 
> An overlay can't fix it for the AppImage, since runelite's own launcher always switches into its own folder no matter where it's started from. The upstream PR plus the nixpkgs `runelite` patch should fix this instead.

👍 Excellent work!
