From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd/firefox: NixOS is bad at handling various memory overload situations; should be fixed in firefox, systemd and maybe other browsers; upstream bugs apply.
Date: Sun, 31 Aug 2025 19:52:42 +0000
Message-ID: <435587.c3240372675@nixpkgs.nixlore.dev>
In-Reply-To: <435587@nixpkgs.nixlore.dev>
References: <435587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435587#issuecomment-3240372675
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly I'm kind of struggling to see what systemd could really do for this. They can't really provide configuration to automatically prefer killing firefox and/or other apps, as that may go against what certain users would want.

As an solution, consider getting an app launcher that supports launching applications in their own systemd service or scope unit, and set `OOMPolicy=` and/or `OOMScoreAdjust=` for those. Since we use NixOS, you could declare this unit with `.overrideStrategy = "asDropin";`, which will hook it onto the unit once it comes up by your launcher.
