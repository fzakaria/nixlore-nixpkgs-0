From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] cachix: 1.7.9 -> 1.9.1
Date: Sat, 13 Dec 2025 22:33:25 +0000
Message-ID: <454831.c3649877834@nixpkgs.nixlore.dev>
In-Reply-To: <454831@nixpkgs.nixlore.dev>
References: <454831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454831#issuecomment-3649877834
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, you are suggesting what exactly for backports then?

Security fixes, serious bugfixes.

If a project is, themselves, signifying that a change isn't the most minor change they can make through the version number, that is often the first clue. People using a stable branch need to have confidence that they can track the stable branch with only minimal testing and they won't wake up in the morning with their production systems broken. Otherwise they will simply stop updating and not get security updates. Or just stop using NixOS for important systems at all.

> What kind of error do you get? Maybe we can help :)

There is either some change in the auto-detection of watch-exec watch modes or the post-build-hook method has stopped working on the official nix docker image - that should make it pretty easy to reproduce. I can work around it just fine by explicitly setting `--watch-mode store` now I noticed this, but I wasted a day bisecting an irrelevant branch because it hadn't entered my mind that this could have been introduced in the stable branch. Then I had a flashback to the last time this happened with cachix.
