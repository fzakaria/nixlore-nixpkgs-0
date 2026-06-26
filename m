From: "in-a-dil-emma" <in-a-dil-emma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/system-path: don't link `/etc/xdg/` uncoditionally"
Date: Fri, 26 Jun 2026 11:00:48 +0000
Message-ID: <534752.c4808908637@nixpkgs.nixlore.dev>
In-Reply-To: <534752@nixpkgs.nixlore.dev>
References: <534752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534752#issuecomment-4808908637
X-GitHub-Login: in-a-dil-emma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it read them from `/etc/xdg/` itself or of a subdirectory thereof?

It depends on where the application chooses to store its config files, but in the case of KDE applications they are usually not storing their config files in a subdirectory.

For simplicity sake we assume that `$XDG_CONFIG_DIRS` is set to the string `/run/current-system/sw/etc`.
`/run/current-system/sw/etc/xdg/kwinrc` is read first and then `$XDG_CONFIG_HOME/kwinrc` "layered" on top of it.
The directories listed in `$XDG_CONFIG_DIRS` are traversed in order.
This is how I configure plasma on my (multi-user) NixOS systems.

You can read about it here: https://develop.kde.org/docs/administration/kiosk/introduction

Edit: Some packages also ship their own configs in `$out/etc/xdg` (you can check yourself `nix-locate --at-root --regex -- '/etc/xdg/\w+rc'`)
