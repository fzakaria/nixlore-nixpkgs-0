From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] action-validator: 0.8.0 -> 0.9.0
Date: Fri, 10 Apr 2026 08:34:13 +0000
Message-ID: <508416.r4088379710@nixpkgs.nixlore.dev>
In-Reply-To: <508416@nixpkgs.nixlore.dev>
References: <508416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508416#pullrequestreview-4088379710
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since some of the tests now assume they are 1) run in a git repository 2) have access to git cli, it seems like doCheck = false; is the right approach. I seem to recall that for reproducibility reasons Nix does not provide a .git in the build/test environment. Happy to be corrected.

Git can still provide reproducibility with a `.git` directory, it is just it needs to take extra care. There is a reason `leaveDotGit` exists.

I would strong prefer us to try to keep tests enabled since this ensures the package is working correctly. If possible either disable the tests that depend on git or use `leaveDotGit` to keep the `.git` directory in `src` (the main issue with `leaveDotGit` is that it increases the `src` size because it needs to clone the repo instead of extracting an archive).
