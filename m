From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] systemd: drop most patches
Date: Wed, 18 Feb 2026 07:33:23 +0000
Message-ID: <488508.rc2820783361@nixpkgs.nixlore.dev>
In-Reply-To: <488508.rc2781791855@nixpkgs.nixlore.dev>
References: <488508@nixpkgs.nixlore.dev> <488508.rc2781791855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488508#discussion_r2820783361
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/0006-hostnamed-localed-timedated-disable-methods-that-cha.patch b/pkgs/os-specific/linux/systemd/0006-hostnamed-localed-timedated-disable-methods-that-cha.patch
> @@ -1,105 +0,0 @@
> -From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001

I'm not saying we shouldn't drop this patch. I'm saying we shouldn't drop this patch without a mechanism in place that prevents stateful changes from being lost. That means:
- Either the newfangled mutable /etc overlay thing is active, so stateful changes are possible and persistent
- or the services are pointed to /etc/static for their configuration, so stateful changes aren't possible (so they can't be lost). I think this is very feasible to do in or before this PR, because as far as I can tell every one of the configuration files has a corresponding environment variable that can be used to override its location.
