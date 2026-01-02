From: "felixmr1" <felixmr1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rtkit: 0.13 -> 0.14, refactor; nixos/rtkit: refactor
Date: Fri, 02 Jan 2026 14:10:40 +0000
Message-ID: <470633.c3705403371@nixpkgs.nixlore.dev>
In-Reply-To: <470633@nixpkgs.nixlore.dev>
References: <470633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470633#issuecomment-3705403371
X-GitHub-Login: felixmr1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice work on this!

Just tested this on my ThinkPad P1 and it completely fixes the suspend/resume issue I've been having with GNOME Shell!

Before this, every time I'd wake my laptop from sleep, GNOME Shell would crash and restart. Digging through the logs showed rtkit was freaking out about the "canary thread starving" during suspend and then killing all the realtime threads (including gnome-shell) when the system came back up.

This is a longstanding bug that's been reported for years:
  - https://github.com/heftig/rtkit/issues/13
  - https://bugzilla.redhat.com/show_bug.cgi?id=688282 (from 2011!)
  - https://bugs.freedesktop.org/show_bug.cgi?id=45241

I tested your branch using a flake overlay and it seems to work now!

The suspend/resume handling has been broken in rtkit for years (upstream fix was https://github.com/heftig/rtkit/pull/35)
