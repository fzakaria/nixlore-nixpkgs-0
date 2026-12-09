From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jagex-launcher: Creates `~/settings.json`
Date: Wed, 09 Dec 2026 15:39:13 +0000
Message-ID: <599852.c7556530644@nixpkgs.nixlore.dev>
In-Reply-To: <599852@nixpkgs.nixlore.dev>
References: <599852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599852#issuecomment-7556530644
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you perhaps using the module that replaces the AppImage RuneLite with nixpkgs RuneLite?

I used to, but I swapped to the new Nixpkgs jagex-launcher today and rebooted.

> RuneLite has a behavior where it creates settings.json in the folder it is started from. The AppImage starts it inside its own read-only folder, so it then goes to ~/.runelite/launcher/settings.json instead. With the jagex-launcher package's default setup, it is created in a temporary folder (/tmp/appimage_extracted_*/) due to APPIMAGE_EXTRACT_AND_RUN=1. A harmless bug, but it can be annoying if you have a 4K display for example, since settings like the scale are lost when /tmp is cleared or RuneLite updates.

I thought maybe it could've been a leftover desktop file, but I also tried to run from Bash, and got an interesting log entry mentioning an "existing game client installation" near the end:
```console
❯ jagex-launcher
Note: Running with --no-sandbox since unprivileged_userns_clone is disabled or apparmor_restrict_unprivileged_userns is enabled.
16:16:17.010 (main) › Platform and architecture detected: linux (x64)
16:16:17.020 (main) › Detected user timezone: Europe/Zurich (GMT+01:00)
16:16:17.020 (main) › Application startup initiated.
16:16:17.021 (main) › main window already destroyed
[117216:1209/161617.086786:ERROR:electron/shell/browser/browser_linux.cc:61] Failed to create file “/nix/store/jnkar7zra8ijv9ac9z2x2cx2c6gdc281-mimeapps.list.6KQ0Z3”: Read-only file system
16:16:17.104 (main) › APPIMAGE env is not defined, current application is not an AppImage
Error: net::ERR_CONNECTION_REFUSED
    at SimpleURLLoaderWrapper.<anonymous> (node:electron/js2c/browser_init:2:143434)
    at SimpleURLLoaderWrapper.emit (node:events:514:28)
Error: net::ERR_CONNECTION_REFUSED
    at SimpleURLLoaderWrapper.<anonymous> (node:electron/js2c/browser_init:2:143434)
    at SimpleURLLoaderWrapper.emit (node:events:514:28)
Error: net::ERR_CONNECTION_REFUSED
    at SimpleURLLoaderWrapper.<anonymous> (node:electron/js2c/browser_init:2:143434)
    at SimpleURLLoaderWrapper.emit (node:events:514:28)
16:16:24.281 (main) › Launching RuneLite configuration.
16:16:29.092 (main) › Preparing RuneLite launch.
16:16:29.093 (main) › Checking for existing game client installation. {
  installPath: '/home/victor/.local/share/Jagex Launcher/games/runelite/RuneLite.AppImage'
}
16:16:29.093 (main) › Launching RuneLite for character: Nerdwegian.
16:16:29.099 (main) › Launched RuneLite.
```
Unfortunately, `rm -rf .local/share/Jagex\ Launcher` doesn't fix it. After doing that, `jagex-launcher` no longer mentions the directory. But it still shows me as logged in. Is it storing the login info in `/tmp/appimage_extracted_*`? I don't see that directory. And now the Old School Settings dialogue warns that "RuneLite must be installed before configuring".

> Using nixpkgs RuneLite, it starts from ~ (the launcher's working directory), so it makes sense that settings.json would be there.

Yep, I think that must be what is happening.

> The real fix would be in nixpkgs RuneLite or upstream RuneLite so we fix all cases in one go. I also maintain it, so I can take a look into that later, or open a PR upstream. it should be simple. You can also do a quick fix in the shim by adding cd ${cfg.runelitePackage} before exec, so it falls back to ~/.runelite/launcher/settings.json.

Thank you for the tip! But I'm not sure what you mean by `cd ${cfg.runelitePackage}` - there's no such setting in current master.

What do you think about this list of tasks?

- [ ] Avoid attempting to create a `mimeapps.list` file in the Nix store, ideally by pointing Electron to the relevant XDG directory.
- [ ] Fix RuneLite so that it respects XDG directories.
- [ ] Maybe figure out how to clean up after a previous launcher installation? I can look into that. It might even be handy for major release updates in the future.
- [ ] Create an overlay to change the working directory to somewhere more appropriate for RuneLite's `settings.json`.
