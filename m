From: "iniw" <iniw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: stdenv manpages aren't available on devshells
Date: Tue, 25 Nov 2025 19:00:35 +0000
Message-ID: <456879.c3577133145@nixpkgs.nixlore.dev>
In-Reply-To: <456879@nixpkgs.nixlore.dev>
References: <456879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456879#issuecomment-3577133145
X-GitHub-Login: iniw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be related to the weird relationship `/usr/` has with the path provided by `$DEVELOPER_DIR`. 

There is a link between the contents of `$DEVELOPER_DIR/usr/` and `/usr/`. For example when inside of a devshell, running `/usr/bin/python3` actually runs nix's python (!), because that binary actually is actually a shim that runs `$DEVELOPER_DIR/usr/bin/python3`.

Following that logic, inside of a devshell `$DEVELOPER_DIR/usr/share/man` doesn't exist, so `man`, which searches for stuff in `/usr/share/man` (set by `/etc/man.conf`) doesn't find it!
