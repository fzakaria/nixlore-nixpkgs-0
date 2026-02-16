From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] systemd: drop most patches
Date: Mon, 16 Feb 2026 12:20:41 +0000
Message-ID: <488508.rc2812161803@nixpkgs.nixlore.dev>
In-Reply-To: <488508.rc2781791855@nixpkgs.nixlore.dev>
References: <488508@nixpkgs.nixlore.dev> <488508.rc2781791855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488508#discussion_r2812161803
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/0006-hostnamed-localed-timedated-disable-methods-that-cha.patch b/pkgs/os-specific/linux/systemd/0006-hostnamed-localed-timedated-disable-methods-that-cha.patch
> @@ -1,105 +0,0 @@
> -From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001

> Do they use the mutable etc overlay so that the next system activation doesn't undo it (since the change will be in the upper layer dir)?

Yes, exactly.

> Does that actually work reliably?

I've heard no complaints. It works very well.

> That said, I'm very unsure that doing so if feasible enough to fit into this PR. If not, I'm inclined to say we drop the restrictive behavior, partly because that restrictive behavior involves systemd patching, but also because it makes other use cases more impossible.

It will not be. I agree with you, we should drop the patches.

I do agree with all of you that we should have clear ownership of config files. However, patching systemd is not the right solution. I think what we eventually want is something like `environement.usr` that we can configure from the module system like `environment.etc`. However, we will make this a read-only overlay. Then we have perfect and full ownership over all the config, enforced by the kernel. This will make us even more systemd compliant: more things will just work with nice error messages. However, this needs to be accomplished in separate PRs. We should not make this a requirement for dropping the patches.
