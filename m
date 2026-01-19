From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: redmine: Fails to start after update
Date: Mon, 19 Jan 2026 08:48:45 +0000
Message-ID: <481126.c3767143671@nixpkgs.nixlore.dev>
In-Reply-To: <481126@nixpkgs.nixlore.dev>
References: <481126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481126#issuecomment-3767143671
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at what happens and here is my summary: The state (caches, logs, user-uploaded files, etc.) actually lives in `/var/lib/redmine`, which is the directory determined by NixOS configuration. However redmine [expects the state to be intermixed with the source code](https://www.redmine.org/projects/redmine/wiki/RedmineInstall#Step-8-File-system-permissions). Therefore, `redmine` derivation replaces the state directories in `$out` with symlinks to `/run/redmine` because it doesn't know the NixOS configuration. It's up to the NixOS to point these symlinks to the correct location.

I think that Atemu's point 2 is a way to go. Just create the symlinks in `preStart` instead of in `systemd.tmpfiles.rules`. The latter should be used only for `cfg.stateDir`, i.e. creating `/var/lib/redmine/*`.
