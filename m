From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbluray: enable all features by default
Date: Wed, 14 Jan 2026 00:58:33 +0000
Message-ID: <469552.c3747199935@nixpkgs.nixlore.dev>
In-Reply-To: <469552@nixpkgs.nixlore.dev>
References: <469552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469552#issuecomment-3747199935
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah, so gvfs is the reason why so many packages depend on libbluray (well, ffmpeg is probably the _bigger_ reason). [it uses libbluray](https://gitlab.gnome.org/GNOME/gvfs/-/blob/8138871102869937ee8bb988aad0a78b76fff804/common/gvfsmountinfo.c#L395) to extract a name and icon from any given disk: i'd have guessed it doesn't need menu support to do this, but actually it explicitly sets `BLURAY_PLAYER_SETTING_MENU_LANG` before calling `bd_get_meta` so maybe menus get used a lot under the hood?
