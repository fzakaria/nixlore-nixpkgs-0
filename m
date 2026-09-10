From: "mrsinham" <mrsinham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deskflow: fix fd leaks in the Wayland wl-clipboard backend
Date: Thu, 10 Sep 2026 18:02:55 +0000
Message-ID: <557418.c5623180542@nixpkgs.nixlore.dev>
In-Reply-To: <557418@nixpkgs.nixlore.dev>
References: <557418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557418#issuecomment-5623180542
X-GitHub-Login: mrsinham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shymega Fair enough, and I won't fight the close if that's where you and @flacks land. I'd just like the tradeoff to be clear first.

This isn't a revert. The wl-clipboard backend is still in 1.26.0, which is what master ships today. I'm not bringing anything back, I'm fixing two bugs in code we already ship: the listening socket is created without FD_CLOEXEC and leaks into the daemonized wl-copy helpers, so the port stays bound after exit and the next start fails with EADDRINUSE; and every clipboard write leaks a QProcess (3 pipes + forkfd + a zombie), which ends in EMFILE after about two days of normal use. That's what I hit, that's what I fixed. The file is gone from Deskflow master, so I don't really see how this turns into a support burden for @sithlord48 and the team - there's nothing left upstream for it to attach to.

On waiting for demand to show up: from 1.27 the clipboard only goes through the portal, which in practice means Mutter and KWin. xdg-desktop-portal-hyprland doesn't implement org.freedesktop.portal.RemoteDesktop (hyprwm/xdg-desktop-portal-hyprland#252, open since August 2024), so on Hyprland 1.27 means no clipboard at all, with no fallback. I get why upstream did it - keeping a backend nobody wants to maintain has a cost too - but the practical result is that compositors without the portal are left out for now. And the users this patch helps are precisely the ones stuck on 1.26 because of that. They're not going to turn up voting on an issue for a backend that's already been deleted.

So my case is narrow: while nixpkgs is on 1.26.0, this makes the package we ship actually work instead of degrading after a day or two of uptime. I've been running both patches since late August - fd count stays flat, no zombie wl-copy, restarts work. Once nixpkgs moves to 1.27 the patch stops applying and goes away on its own. If you'd rather not carry it until then, close it and I'll keep them in my overlay. No hard feelings.
