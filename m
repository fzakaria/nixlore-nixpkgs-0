From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jagex-launcher: Creates `~/settings.json`
Date: Wed, 09 Dec 2026 14:51:47 +0000
Message-ID: <599852.c7554977636@nixpkgs.nixlore.dev>
In-Reply-To: <599852@nixpkgs.nixlore.dev>
References: <599852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599852#issuecomment-7554977636
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you perhaps using the module that replaces the AppImage RuneLite with nixpkgs RuneLite?

RuneLite has a behavior where it creates settings.json in the folder it is started from. The AppImage starts it inside its own read-only folder, so it then goes to ~/.runelite/launcher/settings.json instead. With the jagex-launcher package's default setup, it is created in a temporary folder (/tmp/appimage_extracted_*/) due to APPIMAGE_EXTRACT_AND_RUN=1. A harmless bug, but it can be annoying if you have a 4K display for example, since settings like the scale are lost when /tmp is cleared or RuneLite updates.

Using nixpkgs RuneLite, it starts from ~ (the launcher's working directory), so it makes sense that settings.json would be there.

The real fix would be in nixpkgs RuneLite or upstream RuneLite so we fix all cases in one go. I also maintain it, so I can take a look into that later, or open a PR upstream. it should be simple. You can also do a quick fix in the shim by adding cd ${cfg.runelitePackage} before exec, so it falls back to ~/.runelite/launcher/settings.json.
