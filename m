From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twinejs: init at 2.11.1
Date: Sun, 11 Jan 2026 15:42:34 +0000
Message-ID: <478865.r3647904099@nixpkgs.nixlore.dev>
In-Reply-To: <478865@nixpkgs.nixlore.dev>
References: <478865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478865#pullrequestreview-3647904099
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for packaging this! I have some suggestions:

- Might want to use `copyDesktopItems` in addition to `makeDesktopItem`. You can grep through the tree to find lots of examples.
- Can you fill out the desktop item with stuff like Categories, Keywords, MimeType, etc? Just so it's easy to find in launchers. [AUR package](https://aur.archlinux.org/cgit/aur.git/tree/twinejs.desktop?h=twinejs-standalone) has this comment which should probably be added here.
- Shouldn't need to convert the SVG to PNG and do all the resizing steps. Desktop files can read SVG. Just place it in `$out/share/icons/hicolor/scalable/apps`
- The icon is the generic Wayland icon in the taskbar/titlebar. I didn't install it system-wide, so don't know if that's the reason. 
- On that note, does it need to be ran in Wayland mode? Can the `makeWrapper` flag be an optional argument?
