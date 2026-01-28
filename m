From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama: DynamicUser is unconditionally set to true even when a static user account is set
Date: Wed, 28 Jan 2026 09:46:58 +0000
Message-ID: <483840.c3810167136@nixpkgs.nixlore.dev>
In-Reply-To: <483840@nixpkgs.nixlore.dev>
References: <483840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483840#issuecomment-3810167136
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless I'm mistaken, it shouldn't be necessary to change the `DynamicUser = true;` line. The [systemd documentation for `DynamicUser`](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#DynamicUser=) says:

> The user and group name to use may be configured via `User=` and `Group=` ... If a statically allocated user or group of the configured name already exists, it is used and no dynamic user/group is allocated.

So the setting should just reduce to some basic hardening stuff now that you've assigned a static `ollama` user and group.

Is it possible that you started the service with a dynamic user before rebuilding with a static user? That might screw up ownership of persistent files.

Another plausible explanation could be that the real conflict is when you set  `users.users.ollama = {home = "/var/lib/ollama"; createHome = true;}`. Systemd will normally set `/var/lib/ollama` to a symlink to `/var/lib/private/ollama` for dynamic users. So it's possible you broke that symlink with these lines.
