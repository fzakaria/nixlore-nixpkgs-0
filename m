From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] es-de: init at 3.4.1
Date: Mon, 16 Nov 2026 17:58:45 +0000
Message-ID: <552778.c6924615424@nixpkgs.nixlore.dev>
In-Reply-To: <552778@nixpkgs.nixlore.dev>
References: <552778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552778#issuecomment-6924615424
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing worth mentioning: by default, ES-DE stores its app data to ~/ES-DE, which is a very bad default ([relevant issue](https://gitlab.com/es-de/emulationstation-de/-/work_items/1622))

I think it could make sense to set ESDE_APPDATA_DIR to $XDG_DATA_HOME/ES-DE (falling back to ~/.local/share/ES-DE) instead of using the default location directly in the package definition. The issue mentions $XDG_CONFIG_HOME, but I think $XDG_DATA_HOME makes the most sense given the content of the folder (and you're not really supposed to edit the settings files by hand anyway).

Also, 3.5.0 is available, and we now need https://github.com/NixOS/nixpkgs/pull/588660 before merging.
