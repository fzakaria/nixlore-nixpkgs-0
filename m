From: "nikamarisa" <nikamarisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm should use systemd-userdbd
Date: Wed, 13 May 2026 14:35:38 +0000
Message-ID: <458058.c4442111721@nixpkgs.nixlore.dev>
In-Reply-To: <458058@nixpkgs.nixlore.dev>
References: <458058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458058#issuecomment-4442111721
X-GitHub-Login: nikamarisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm currently running `staging-next`+[#517777](https://github.com/NixOS/nixpkgs/pull/517777) on my system and haven't encountered any issues from that, but I honestly also don't quite understand why it's needed. 🤔 Strange, but if it helps us ship gnome 50 in time, I guess it'll work.

That might be because when GDM creates  greeter users on demand, it will create their home directory as `/run/gdm/home/gdm-greeter{,-2,-3,-4,-5}` and so on.  It also create a `gdm.conf` in `.config/environment.d/` in the users home.

So it might be worth a try to just change our greeter users home directories to be in the same place.

> nixbld users being classified as regular users rather than system users

Since this is only an issue if systemd-userdb is used, one could omit the nixbld users from `/etc/passwd` and instead create drop-in files as describes in [nss-systemd(8)](https://www.freedesktop.org/software/systemd/man/260/nss-systemd.html#Static%20Drop-In%20JSON%20User/Group%20Records).
Such JSON user records can be explicitly marked as system users via their `disposition` field.

https://github.com/user-attachments/assets/d685d027-16d5-4fa3-9607-218b01350f82
