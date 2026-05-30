From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: 1.6.1 -> 1.7.0
Date: Sat, 30 May 2026 08:50:02 +0000
Message-ID: <525790.c4582319027@nixpkgs.nixlore.dev>
In-Reply-To: <525790@nixpkgs.nixlore.dev>
References: <525790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525790#issuecomment-4582319027
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we're hitting the same problem as the Cosmic DE version bump in #524670 and this should hopefully be fixed in #525255.

What I think is happening is:
- tuwunel has some git deps,
- the Cargo machinery in nixpkgs tries to fetch those git deps as part of the `-vendor` derivation,
- a git update in nixpkgs has made it so that git now runs some background tasks during clones,
- these background tasks may or may not finish while the build is running leading to different files on disk on different hosts,
- the fix is to disable the background tasks which is what the PR above does.

Copying the patch from the #525255 on top of this PR makes the build succeed locally for me.  This leads me to think the hash in this PR is the correct one and my machine had the non-deterministically bad clone.

I'm going to deploy this to my server and approve afterwards.
