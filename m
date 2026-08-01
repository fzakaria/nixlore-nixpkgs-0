From: "quentinmit" <quentinmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: v260.2 -> v261
Date: Sat, 01 Aug 2026 20:04:10 +0000
Message-ID: <525195.c5153189987@nixpkgs.nixlore.dev>
In-Reply-To: <525195@nixpkgs.nixlore.dev>
References: <525195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525195#issuecomment-5153189987
X-GitHub-Login: quentinmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We usually don't bump systemd versions in the stable release. If the current 260.x release has a broken `systemd-ssh-proxy`, that fix should be backported to a 260.x. Can you raise this upstream?

Oh! I didn't realize that systemd regularly backports fixes to old branches. This commit got backported to 260.2, which is already in NixOS. Unfortunately, `systemd-ssh-proxy` still doesn't work in 260.2, but I think that's because there's also a second bug. I'll try to chase that upstream.

(Brief summary: `systemd-ssh-proxy` now looks for a machine in the per-user `systemd-machined.socket` before it looks for it in the system `systemd-machined.socket`. But if the per-user socket doesn't exist because the socket unit is not started, it fails immediately without consulting the system `systemd-machined`. Without https://github.com/systemd/systemd/pull/41824, it also segfaults before consulting the system `systemd-machined`.)
