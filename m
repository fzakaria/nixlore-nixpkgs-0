From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxPackages.zfs_2_3 (staging-next)
Date: Wed, 20 Aug 2025 16:43:45 +0000
Message-ID: <435293.c3207204134@nixpkgs.nixlore.dev>
In-Reply-To: <435293@nixpkgs.nixlore.dev>
References: <435293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435293#issuecomment-3207204134
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We discussed that in the past days a bit on the matrix staging channel.
If I understood the issue correct, we have currently an issue with kernel modules using autoconf and we are providing an unwrapped compiler (but that is correct).

It breaks something in the ac_prog_cc from autoconf.

~If something of the above is misunderstood by me or wrong, please let the people know.~

~What I wanted to do at some time today (was busy before)~
~-  check if an compile autoconf module with wrapped compiler still runs fine (so boot a system with that change)~
~- check if we really passed a wrapped compiler as CC in current master/unstable~
~- create a PR to use again the wrapper compiler (if it was the behavior before and also still runs with the other changes)~
~- leave the unwrapping actions for the next staging cycle and to people knowing more about the topic (as I was just bisecting that to get zfs running again and my knowledge here is VERY limited)~

edit: leaving it then for people acutally knowing what to do.
