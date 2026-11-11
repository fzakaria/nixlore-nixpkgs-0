From: "b6d5b38e0d7ae6bd0d951815cd92df43" <b6d5b38e0d7ae6bd0d951815cd92df43@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] injectd: init at 1.0.0
Date: Wed, 11 Nov 2026 22:27:35 +0000
Message-ID: <586414.c6808579843@nixpkgs.nixlore.dev>
In-Reply-To: <586414@nixpkgs.nixlore.dev>
References: <586414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586414#issuecomment-6808579843
X-GitHub-Login: b6d5b38e0d7ae6bd0d951815cd92df43
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I switched from arch to nix right in the middle of writing this tool, so a lot of old FHS habits stay with me.

I went ahead and sorted out all those issues in a `v1.0.1` release and pushed the update here:
- Switched to `fetchFromCodeberg`.
- Custom messages now properly check `~/.config/injectd/` and `/etc/injectd/` so nothing relies on editing `/usr/share`, and the paths are now passed cleanly through cmake without needing `postPatch`.
- `install`, `uninstall`, and `disable` now detect nix and explain how to configure/disable it declaratively instead of trying to touch read only paths or mess with systemd imperatively.
- Added the MIT license file and headers.

(I should disclose that I did use some help from gemma to work through these fixes and get the nix packaging right.)

Regarding the package itself... I know it doesn't really have any serious functional purpose and is mostly just for fun, but as far as I know there isn't really an existing program in nixpkgs that does this, which is why I thought it'd be a nice addition.

Does your note about the 9 commits and project age mean it's pretty much a nogo for nixpkgs right now? If so, no worries... I'll just stick with NUR, but I'd like to know if I can reopen the request when the project matures or gains traction.
