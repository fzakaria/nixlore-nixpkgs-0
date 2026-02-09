From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] systemd: drop most patches
Date: Mon, 09 Feb 2026 10:20:02 +0000
Message-ID: <488508.rc2781791855@nixpkgs.nixlore.dev>
In-Reply-To: <488508.patch.84cc9d463660@nixpkgs.nixlore.dev>
References: <488508@nixpkgs.nixlore.dev> <488508.patch.84cc9d463660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488508#discussion_r2781791855
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/0006-hostnamed-localed-timedated-disable-methods-that-cha.patch b/pkgs/os-specific/linux/systemd/0006-hostnamed-localed-timedated-disable-methods-that-cha.patch
> @@ -1,105 +0,0 @@
> -From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001

I think most of these should remain, because without them we return success and change a setting that will then (contrary to the behaviour users would expect from systemd) _not_ persist past the next system activation. This isn't just a UX issue, it's a fix for a bug that arises from the interaction of NixOS and systemd.
