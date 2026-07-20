From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gnomeExtensions: bump 2026-07-19
Date: Mon, 20 Jul 2026 12:40:12 +0000
Message-ID: <543561.r4731709066@nixpkgs.nixlore.dev>
In-Reply-To: <543561@nixpkgs.nixlore.dev>
References: <543561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543561#pullrequestreview-4731709066
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for your work on this!

It took a while to review the full diff and test everything, but I think I have a good handle on the changes now. :)

The only thing that's currently blocking imo is `nixosTests.gnome-extensions` failing. This line seems to be a culprit, at least for me locally (it's probably racy):

https://github.com/NixOS/nixpkgs/blob/843cc709e90f5803e561b69a785ce14700af8fff/nixos/tests/gnome-extensions.nix#L149

The first condition never fires because `getState(extension)` returns something like `"  State: ACTIVATING\n"` (see the regex), so we never actually wait if the status is `ACTIVATING`. Changing this condition to `"ACTIVATING" in getState(extension)` fixes a few subtests for me.

But then there's also `system-monitor-next` failing to activate, which also causes `nixosTests.gnome-extensions` to fail (see my review comment on that for details).

FYI, someone also mentioned in https://github.com/NixOS/nixpkgs/pull/531963#issuecomment-5006920871 that `gnomeExtensions.user-themes-x` is currently broken at runtime. In case that's a regression, it would be great to fix that as well.
