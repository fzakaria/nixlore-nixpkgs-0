From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] systemd: drop most patches
Date: Mon, 09 Feb 2026 10:55:40 +0000
Message-ID: <488508.rc2781967515@nixpkgs.nixlore.dev>
In-Reply-To: <488508.rc2781791855@nixpkgs.nixlore.dev>
References: <488508@nixpkgs.nixlore.dev> <488508.rc2781791855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488508#discussion_r2781967515
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/0006-hostnamed-localed-timedated-disable-methods-that-cha.patch b/pkgs/os-specific/linux/systemd/0006-hostnamed-localed-timedated-disable-methods-that-cha.patch
> @@ -1,105 +0,0 @@
> -From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001

I know of actually valid uses case where people undo this patch because they want to use exactly this feature.

> contrary to the behaviour users would expect from systemd

Users also expect to be able to call these APIs with valid parameters and succeed. Returning an error for something that works for every other distro is very unintuitive and frustrating. If the setting just doesn't persist, there are easy workarounds (like changing your NixOS config). If you simply cannot use these systemd APIs, you have to patch systemd (which is probably the worst user experience I've ever seen).

I have a very strong opinion that this patch actually makes user experience *worse*.
