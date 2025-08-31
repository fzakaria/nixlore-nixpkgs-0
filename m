From: "mikedlr" <mikedlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd/firefox: NixOS is bad at handling various memory overload situations; should be fixed in firefox, systemd and maybe other browsers; upstream bugs apply.
Date: Sun, 31 Aug 2025 16:03:20 +0000
Message-ID: <435587.c3240241938@nixpkgs.nixlore.dev>
In-Reply-To: <435587@nixpkgs.nixlore.dev>
References: <435587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435587#issuecomment-3240241938
X-GitHub-Login: mikedlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so I had a reasonably clear example of the problem this morning. I see now from the logs that this was triggered by a nixos-upgrade-start job which ran, starting from . When this happened the system locked up hard and completely. I left it alone for over five hours. At no point, with multiple tries over five hours did the system recover enough to put up a password prompt. I only got a login prompt once and that timed out. Near the end of that time the following oom-kills were run:

```
Aug 31 10:10:19 kinga kernel: ThreadPoolForeg invoked oom-killer: gfp_mask=0x140cca(GFP_HIGHUSER_MOVABLE|__GFP_COMP), order=0, oom_score_adj=0
Aug 31 10:10:19 kinga kernel: Out of memory: Killed process 369541 (chromium) total-vm:1476779536kB, anon-rss:33588kB, file-rss:440kB, shmem-rss:412kB, UID:1000 pgtables:980kB oom_score_adj:300
Aug 31 10:10:19 kinga kernel: systemd invoked oom-killer: gfp_mask=0x140cca(GFP_HIGHUSER_MOVABLE|__GFP_COMP), order=0, oom_score_adj=0
Aug 31 10:10:19 kinga kernel: Out of memory: Killed process 369533 (chromium) total-vm:1476795876kB, anon-rss:28548kB, file-rss:0kB, shmem-rss:1952kB, UID:1000 pgtables:1904kB oom_score_adj:300
Aug 31 10:10:19 kinga kernel: HangWatcher invoked oom-killer: gfp_mask=0x140cca(GFP_HIGHUSER_MOVABLE|__GFP_COMP), order=0, oom_score_adj=0
Aug 31 10:10:19 kinga kernel: Out of memory: Killed process 373025 (chromium) total-vm:1476720888kB, anon-rss:24724kB, file-rss:572kB, shmem-rss:216kB, UID:1000 pgtables:892kB oom_score_adj:300
Aug 31 10:10:19 kinga kernel: systemd invoked oom-killer: gfp_mask=0x140cca(GFP_HIGHUSER_MOVABLE|__GFP_COMP), order=0, oom_score_adj=0
Aug 31 10:10:19 kinga kernel: Out of memory: Killed process 373034 (chromium) total-vm:1476703880kB, anon-rss:17992kB, file-rss:92kB, shmem-rss:0kB, UID:1000 pgtables:748kB oom_score_adj:300
Aug 31 10:10:19 kinga kernel: kworker/u49:1 invoked oom-killer: gfp_mask=0x2cc0(GFP_KERNEL|__GFP_NOWARN), order=0, oom_score_adj=0
Aug 31 10:10:19 kinga kernel: Out of memory: Killed process 444547 (Isolated Web Co) total-vm:4103236kB, anon-rss:1130784kB, file-rss:256kB, shmem-rss:1828kB, UID:1000 pgtables:5956kB oom_score_adj:167
```

Note that the systemd-oomd never kills any firefox processes. That only, finally, very late, comes from the kernel, which demonstrates the problem here. 

I had chromium running with a couple of simple web pages and firefox running with many tabs including ones that like YouTube and reddit that are obviously using huge amounts of memory. That means that firefox should be the obvious target for the oom-killer.
