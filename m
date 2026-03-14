From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: fix terminal corruption from background journalctl
Date: Sat, 14 Mar 2026 18:58:23 +0000
Message-ID: <498801.c4061107689@nixpkgs.nixlore.dev>
In-Reply-To: <498801@nixpkgs.nixlore.dev>
References: <498801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498801#issuecomment-4061107689
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the moment my inclination is to revert.

I think in an ideal world we'd have the best of everything: The `switch-to-configuration` process would actually be connected to the user's TTY via its stdio, but would also be resilient to this stdio disappearing, and would *also* log its output to the journal. And @raboof is right that there is an additional concern of the child processes of `switch-to-configuration`; we don't control how those work, so we need to equip them with a stdout / stderr / stdin that will behave sanely in the scenarios we care about.

I think the solution is a pretty simple change to `switch-to-configuration` though. Right at the start, redirect its own stdio to pipes, and loop over those pipes and duplicate their output to both the original stdio (if it still exists / works) and the journal. (I believe this could be done with either threads or with just async / await). This way `nixos-rebuild` doesn't need to be actively reading from the journal, and we can just rely on normal stdio.

_(Sidenote: In principle this would even allow us to use `systemd-run --pty --pipe` (systemd autodetects which is correct), so that at least in the non-ssh case, activation would have access to `/dev/tty`. Whether or not we'd *want* to do that is another matter. It's something that worked implicitly for a very long time, and continued to work when the old nixos-rebuild used `--pty`, but no longer works since nixos-rebuild-ng uses `--pipe` alone; so clearly no one really cares about `/dev/tty` in activation since it's been fine for almost a year now, but it might be nice in principle to support it even though I would argue anyone who wants to use it is doing something wrong)_

But overall the point is: I like the solution I described about making `switch-to-configuration` redirect its own stdio so that child processes still have working stdio, and then manually redirecting that to the journal and the original stdio when it still works. But that is based on reverting the existing solution, so that's at the very least the first step.
