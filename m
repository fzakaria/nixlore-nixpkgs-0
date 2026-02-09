From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] systemd: drop most patches
Date: Mon, 09 Feb 2026 17:58:21 +0000
Message-ID: <488508.rc2783851479@nixpkgs.nixlore.dev>
In-Reply-To: <488508.rc2781791855@nixpkgs.nixlore.dev>
References: <488508@nixpkgs.nixlore.dev> <488508.rc2781791855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488508#discussion_r2783851479
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/0006-hostnamed-localed-timedated-disable-methods-that-cha.patch b/pkgs/os-specific/linux/systemd/0006-hostnamed-localed-timedated-disable-methods-that-cha.patch
> @@ -1,105 +0,0 @@
> -From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001

I think failing with a clear reason is a lot better than if it claims to succeed but behaves differently from what the docs say. That said, I agree that blocking the APIs off completely is a bad solution, and I think the approach taken on the timezone side (allow mutable timezone setting iff the setting _isn't_ managed by NixOS) makes more sense.

I've taken a non-exhaustive look at the implementations, and in most of the cases we don't have a way to make systemd "just fail" to write config that's managed by nixos, since it will do atomic replaces that will happily replace symlinks, or, worse, unlink the old file before writing the new one. I think we _should_ enforce clear ownership over the config files in question (either systemd owns them and nixos doesn't touch them or nixos owns them and systemd doesn't write them), and it would be nice if we could do it without patching -- maybe we can use the corresponding environment variables to point them to /etc/static whenever they're managed by NixOS? But I'm very much against removing these patches without some mechanism to replace their functionality.
