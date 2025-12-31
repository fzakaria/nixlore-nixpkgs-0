From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] gnupg: 2.4.8 -> 2.4.9, update freepg patches
Date: Wed, 31 Dec 2025 08:10:48 +0000
Message-ID: <475065.c3701697054@nixpkgs.nixlore.dev>
In-Reply-To: <475065@nixpkgs.nixlore.dev>
References: <475065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475065#issuecomment-3701697054
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais I'm considering updating to 2.4.9 in this PR, but having some issues getting the `static.patch` to apply against the `./configure` script bundled in the 2.4.9 tarball.

~Do you have time to have a look at it?~

EDIT: I'm trying to go down the autoreconfHook route to see if I can make this work with patches on `configure.ac` instead ... maybe
```
~/t/gnupg-2.4.9 $ patch -p1 < ~/nixpkgs/pkgs/tools/security/gnupg/static.patch                
patching file configure
Hunk #1 succeeded at 696 (offset 27 lines).
Hunk #2 succeeded at 1031 (offset 26 lines).
Hunk #3 succeeded at 1808 (offset 35 lines).
Hunk #4 FAILED at 15470.
Hunk #5 succeeded at 16853 with fuzz 2 (offset 1232 lines).
1 out of 5 hunks FAILED -- saving rejects to file configure.rej
patching file configure.ac
```
Pinged FreePG to consider carrying the unmerged upstream patch for this: https://gitlab.com/freepg/gnupg/-/issues/29
