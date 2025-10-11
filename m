From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [Backport release-25.05] victoriametrics: 1.119.0 -> 1.127.0
Date: Sat, 11 Oct 2025 18:19:01 +0000
Message-ID: <450723.c3393564788@nixpkgs.nixlore.dev>
In-Reply-To: <450723@nixpkgs.nixlore.dev>
References: <450723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450723#issuecomment-3393564788
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding victorialogs, i could take a look at backporting any missing PRs later

forget about that, i was looking at it and noticed that the init for victorialogs standalone package was after branch-off for 25.05, thus a breaking change, and VL was removed from the repo in 1.122.0 (#427162) (AFAIK after we init'ed the standalone package in unstable). 
Which is forgot about, i thought that the split was before 25.05...

So we basically removed the victorialogs from stable here.
So the only way to revive it is either by reverting back to 1.121.0 (which is out of date) or introduce the victorialogs package in overall (with the breaking change for the modules default package).
The oldest LTS version is 1.110.x, which is even older than what we had before.

Should i create backports for the victorialogs package code init to bring it back?
