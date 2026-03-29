From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Sun, 29 Mar 2026 13:16:40 +0000
Message-ID: <500971.c4150144180@nixpkgs.nixlore.dev>
In-Reply-To: <500971@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#issuecomment-4150144180
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge please have another look. I left your commits, reverted them and put another refactoring on top of it.

it does:

- simplify the mount logic (in cases where host/guest is different)
- fix all the bugs that this PR used to fix
- add test cases that test all pure functions in doctests, and test all impure filesystem based functions in an external test file. i found that pytest has some facilities that are nicer than what's available in doctest.
- more docstrings and comments everywhere

I tested this on amd and nvidia hardware (using [this cuda repo that provides a derivation that simply runs saxpy in the sandbox and another that runs it in container tests](https://github.com/applicative-systems/nixos-gpu-tests))).
The test `nixosTests.nix-required-mounts` also works.

the CI is currently red because the commit messages are bad. this will be solved once we squash everything after resolving the discussion.
