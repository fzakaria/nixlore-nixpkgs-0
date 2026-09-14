From: "MaxwellDupre" <MaxwellDupre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6.wrapQtAppsHook: add GTK3 GSettings schemas
Date: Mon, 14 Sep 2026 15:51:30 +0000
Message-ID: <563250.c5666738219@nixpkgs.nixlore.dev>
In-Reply-To: <563250@nixpkgs.nixlore.dev>
References: <563250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563250#issuecomment-5666738219
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

K900
That makes sense. I agree that putting the GTK schema path directly into `wrapQtAppsHook` is leaking a GTK-specific concern into the Qt layer.
I was mainly trying to establish the generic fix at the Qt wrapper level rather than adding another Kdenlive-specific `wrapGAppsHook` workaround, but #507455 looks like the cleaner place to solve the underlying problem.
I'll take a closer look at #507455 / #271037 and see whether the appropriate direction is to move this to GTK and then clean up the existing Qt-package workarounds treewide.
