From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixpkgs-plugin-update: prefer release tags by default
Date: Fri, 17 Apr 2026 14:35:15 +0000
Message-ID: <510468.rc3101083571@nixpkgs.nixlore.dev>
In-Reply-To: <510468.rc3095950788@nixpkgs.nixlore.dev>
References: <510468@nixpkgs.nixlore.dev> <510468.rc3095950788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510468#discussion_r3101083571
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names

> @PerchunPak that graph is cumulative, right?
> It might be more helpful to plot the absolute counts (perhaps as a histogram).

It is. In other formats, the line just jumps in various directions and doesn't tell much.

> Not sure what the graph is trying to convey. I know we have plugins that have various levels of lag time, you can't really plot that on a single line.

I was trying to visualize "if we choose a limit of X days, we will rollback Y plugins"

> Yeah, I forgot it was also super close to release time so we need to get it in before that if we're going to roll any back so that we don't have stable ahead of unstable.

Breaking changes restriction will be on 2026-04-27 (in 10 days) and branch-off on 2026-05-18 (in 31 days), so we still have a week to think
https://github.com/NixOS/nixpkgs/issues/503391

---

The ideal solution that I described yesterday on Matrix can be implemented actually. On every Vim plugin update, we check if the current nixpkgs version is newer than what we will update to, and if it is - don't update.
