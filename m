From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Sat, 21 Mar 2026 10:47:29 +0000
Message-ID: <500971.c4103059829@nixpkgs.nixlore.dev>
In-Reply-To: <500971@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#issuecomment-4103059829
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can you please explain what you are doing there on top of the doctest related changes

I am validating your tests (at least one I suspect to be wrong, cf. the failure) and trying to make the new names match the actual functionality.

> i don't really see why we have to cram eeeeeverything into one file

We don't, it just so happened that once I moved what seemed like simple-enough examples into the docstrings there wasn't anything left in the other file. I do, however, need tests to be localized so that I can compare the environment definition against the "expected output", which is how I came to question the `mounts_closure` (`discover_reachable_paths`) implementation.

Feel free to move the more bulky test back into `test_whatever.py` (with `py_modules` now in `pyproject.toml` you shouldn't have trouble adding other top-level modules or package), but please keep tests readable and verifiable.

P.S. Perhaps https://www.youtube.com/watch?v=XpDsk374LDE might help you relax
