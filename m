From: "Soveu" <Soveu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nsncd: /var/run/nscd/socket cannot be created
Date: Sat, 23 Aug 2025 08:21:07 +0000
Message-ID: <432251.c3216563965@nixpkgs.nixlore.dev>
In-Reply-To: <432251@nixpkgs.nixlore.dev>
References: <432251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432251#issuecomment-3216563965
X-GitHub-Login: Soveu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I finally nailed it down:
1. Initially, for some reason, a permanent `/var/run` directory was created (most likely by gdm)
2. `systemd-tmpfiles` couldn't symlink `/var/run` to `/run` because of that
3. `nsncd` fails because of that as a side-effect
4. `mv /var/run /var/run.bak && ln -s ../run /var/run` works, but creates a permanent symlink
5. When trying to reproduce the issue here, I do `rm -rf /var/run.bak && mv /var/run /var/run.bak && reboot`
6. This does not work, **because gdm recreates the directory on shutdown**
7. The `/var/run` directory persists to the next boot

After removing the directory from a live usb, the issue disappears and the symlink is created correctly!
However, how did it happen in the first place?
