From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wpa_supplicant: harden and run as unprivileged user
Date: Fri, 30 Jan 2026 10:40:38 +0000
Message-ID: <427528.c3823047105@nixpkgs.nixlore.dev>
In-Reply-To: <427528@nixpkgs.nixlore.dev>
References: <427528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427528#issuecomment-3823047105
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/NixOS/nixpkgs/pull/484382 addresses this.

It doesn't, though. Even with all those changes applied as overrides, having reverted the `wpa_supplicant` patch, forcing the service to run as `root` again, adding `/` to the bind mounts and so on I'm still getting mysterious permission errors. There's still a huge number of complex systemd options in the service that wasn't there before, and I have to debug these one-by-one.

The toggle needs to completely undo the original changes.
