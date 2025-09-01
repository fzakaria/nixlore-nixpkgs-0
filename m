From: "mikedlr" <mikedlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd/firefox: NixOS is bad at handling various memory overload situations; should be fixed in firefox, systemd and maybe other browsers; upstream bugs apply.
Date: Mon, 01 Sep 2025 17:50:34 +0000
Message-ID: <435587.c3243015101@nixpkgs.nixlore.dev>
In-Reply-To: <435587@nixpkgs.nixlore.dev>
References: <435587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435587#issuecomment-3243015101
X-GitHub-Login: mikedlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt that only applies to early-oom daemon. The systemd-oomd doesn't take oom_score_adj into account. In fact, firefox *also* sets oom_score_adj, but that only applies to the kernel-oomd and on the current configuration of NixOS the kernel-oomd kicks in too late to save the user from memory overallocation caused overpressure. The difference between Firefox and Chromium in this case is that Chromium is in a cgroup which is marked as killable whilst it seems Firefox is put by NixOS into a cgroup which is not a candidate for the systemd-oomd. 

As far as the "bark up their tree" goes, there are also bugs open on Firefox about related issues and hopefully they will fix that. However those are slightly different bugs. The NixOS bug is that NixOS fails to protect *other* processes from the bad effects that may come from a web browser running on the system.
