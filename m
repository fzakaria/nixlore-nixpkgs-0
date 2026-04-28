From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iterm2: fix download URL extraction in update.sh
Date: Tue, 28 Apr 2026 21:44:04 +0000
Message-ID: <513184.c4339310737@nixpkgs.nixlore.dev>
In-Reply-To: <513184@nixpkgs.nixlore.dev>
References: <513184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513184#issuecomment-4339310737
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fix didn't work for me. As mentioned in #512113, the update script already works fine on Darwin, but the issue is that it doesn't work on Linux. Today I had a chance to try it on my Linux machine; for reference, here's the command:

```sh
nix-shell maintainers/scripts/update.nix --argstr package iterm2
```

Here's the log from running that command on the current `nixpkgs-unstable`, i.e. 6368eda62c9775c38ef7f714b2555a741c20c72d:

```
Going to be running update for following packages:
 - iterm2-3.6.6

Press Enter key to continue...

Running update for:
Enqueuing group of 1 packages
 - iterm2-3.6.6: UPDATING ...
 - iterm2-3.6.6: ERROR

--- SHOWING ERROR LOG FOR iterm2-3.6.6 ----------------------



--- SHOWING ERROR LOG FOR iterm2-3.6.6 ----------------------
The update script for iterm2-3.6.6 failed with exit code 141
```

And here's the log from running the same command on this branch, i.e. 4a73775e2c5ed363032532f3e88829783b10668c:

```
Going to be running update for following packages:
 - iterm2-3.6.6

Press Enter key to continue...

Running update for:
Enqueuing group of 1 packages
 - iterm2-3.6.6: UPDATING ...
 - iterm2-3.6.6: ERROR

--- SHOWING ERROR LOG FOR iterm2-3.6.6 ----------------------

/home/sam/github/NixOS/nixpkgs/pkgs/by-name/it/iterm2/update.sh: line 11: syntax error near unexpected token `)'


--- SHOWING ERROR LOG FOR iterm2-3.6.6 ----------------------
The update script for iterm2-3.6.6 failed with exit code 2
```

@emaiax I don't mind being tagged as a reviewer on this PR, but in the future, please test it yourself before pushing.
