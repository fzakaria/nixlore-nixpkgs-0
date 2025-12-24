From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: patch high cpu usage with NAT networking
Date: Wed, 24 Dec 2025 12:16:09 +0000
Message-ID: <472783.c3689649701@nixpkgs.nixlore.dev>
In-Reply-To: <472783@nixpkgs.nixlore.dev>
References: <472783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472783#issuecomment-3689649701
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry if I caused any avoidable work.  Please feel free to revert as you see fit, especially if you consider the risk of any breakage too high in this case.

Just to document my reasoning while creating that pull request:

It was my impression that upstream keeps tickets open until the next release.  That [specific commit](https://github.com/VirtualBox/virtualbox/commit/efa378dadd192af8fbce331e9ec66fb36d65ad3d) got included into their trunk about six weeks ago (I assume, given the commit date; but I can't locate their SVN repo), so I didn't expect any more changes coming with respect to that bug.  Since we often include patches for bugs that got fixed upstream with a release still to come, it seemed reasonable to do so here as well.

The bug makes VirtualBox almost unusable for me (working on NixOS 25.11), as it slows down my machine and drains my battery.  NAT networking is the default mode for new VirtualBox VMs, so I figured it probably affects many more users.
