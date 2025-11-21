From: "C0D3-M4513R" <C0D3-M4513R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/beesd: service start fails with: `line 18: realpath: command not found`
Date: Fri, 21 Nov 2025 16:19:23 +0000
Message-ID: <463320.c3563746605@nixpkgs.nixlore.dev>
In-Reply-To: <463320@nixpkgs.nixlore.dev>
References: <463320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463320#issuecomment-3563746605
X-GitHub-Login: C0D3-M4513R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So apparently the fs uuid is the wrong thing to use here.
When querying `beesd@root.service` it does show a drop-in and that service does start successfully.
(only way I found out is because I used `systemctl status <bees-pid>` after I rebooted)

I am closing this, as this then seems like intended behavior (I imagine getting the btrfs fs uuid to be impossible at build-time).

It would however be nice to be able to start the bees service with a btrfs fs uuid though.
Maybe additionally set the `Environment` in the systemd `beesd@.service` and maybe also replace the `ExecStart` with the wrapped script in the systemd `beesd@.service` (keeping the dropin overrides for `ExecStart` still)?
