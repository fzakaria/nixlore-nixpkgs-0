From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: fix terminal corruption from background journalctl
Date: Fri, 13 Mar 2026 16:07:13 +0000
Message-ID: <498801.c4056242740@nixpkgs.nixlore.dev>
In-Reply-To: <498801@nixpkgs.nixlore.dev>
References: <498801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498801#issuecomment-4056242740
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, doesn't this kind of defeat the purpose? We would be tailing the logs only after everything finished already, no?

Exactly :) - your experiment was valuable in confirming that it's the journalctl running in the background that was messing with your FIDO (though it remains strange).

We could either diagnose that further, or perhaps avoid the issue by invoking `systemd-run` before starting journalctl but remove the `--wait` parameter. In that case we'd have to find some other way to wait until the switch has completed, though.
