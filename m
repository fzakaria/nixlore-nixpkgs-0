From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jagex-launcher: Creates `~/settings.json`
Date: Thu, 10 Dec 2026 13:30:47 +0000
Message-ID: <599852.c7587656999@nixpkgs.nixlore.dev>
In-Reply-To: <599852@nixpkgs.nixlore.dev>
References: <599852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599852#issuecomment-7587656999
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the launcher meant to use the Nixpkgs runelite, or should it use the one it downloads when clicking "play now"?

The downloaded one. The `jagex-launcher` package runs the RuneLite.AppImage it downloads to `~/.local/share/Jagex Launcher/games/runelite/`. It doesn't look at runelite on `$PATH`, so nixpkgs `runelite` in `systemPackages` isn't used unless something like the out-of-tree module replaces the AppImage.

> But the launcher does not run runelite when clicking "play now". Rebooting did not help.

It is your binfmt settings, I was able to reproduce it: with `programs.appimage.binfmt` the AppImage goes through `appimage-run`, and RuneLite's default FORK launch mode re-runs the AppImage to start the client, which fails that way. Disabling binfmt or setting *Launch mode* to *REFLECT* in "Configure RuneLite" fixes it.

> It looks like [setting up the handler](https://gitlab.com/engmark/root/-/merge_requests/1481/diffs) does not prevent the warning from occurring. Either it tries to apply the change unconditionally, or I failed to set it up correctly.

That's expected. The launcher tries on every start, unconditionally. But it is safe to ignore and your login works now.

> Oh, I meant a manual process, like the rm above.

Ah, I see. Your list does cover that, thanks. :) Note that removing `~/.runelite` also deletes RuneLite profiles and plugin settings. We might want that added to the game wiki page, along with some other details from this issue.
