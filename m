From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dbus: fix build on Darwin
Date: Tue, 27 Jan 2026 16:43:58 +0000
Message-ID: <484428.c3806268742@nixpkgs.nixlore.dev>
In-Reply-To: <484428@nixpkgs.nixlore.dev>
References: <484428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484428#issuecomment-3806268742
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you elaborate?

No, because that’s not the problem. I dropped that part. 😓

The issue is Meson is failing to detect `systemd` (and `epoll` and `inotify`). The default should be `auto`, but it’s not failing gracefully. I don’t know whether this is due to the Meson upgrade or due to something that changed upstream. The last successful build I had was from before both upgrades. Setting them in `mesonFlags` fixes whatever the issue is.
