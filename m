From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] systemd: drop most patches
Date: Tue, 10 Feb 2026 10:05:48 +0000
Message-ID: <488508.rc2787004610@nixpkgs.nixlore.dev>
In-Reply-To: <488508.rc2781791855@nixpkgs.nixlore.dev>
References: <488508@nixpkgs.nixlore.dev> <488508.rc2781791855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488508#discussion_r2787004610
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/0006-hostnamed-localed-timedated-disable-methods-that-cha.patch b/pkgs/os-specific/linux/systemd/0006-hostnamed-localed-timedated-disable-methods-that-cha.patch
> @@ -1,105 +0,0 @@
> -From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001

`/etc/static` doesn't exist if you use etc-overlay. If you wan't an immutable /etc, why not just mount it read-only? 

We allow shared ownership all over the place in NixOS: /etc is writable, mutableUsers, imperatively setting bootentries (via bootctl).

I don't understand why these files that systemd touches should be any different. E.g. we don't patch out the ability to set a default bootentry from bootctl either. Quite to the contrary we go significant lengths to enable these use cases.

> as long as we can still provide the same-ish behaviour

I do not want this behaviour. It's not right and never was.

Changing these files via DBUS is completely legitimate (those are the ones we're currently patching out):

- /etc/hostname
- /etc/machine-info
- /etc/locale.conf
- /etc/vconsole.conf
- /etc/localtime
- /etc/adjtime

Ultimately, if you want to enforce single ownership, this patch is not the right battle. IMO you should push for us mounting /etc read-only. systemd already handles this gracefully without any patches.
