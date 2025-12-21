From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Create bore nixos module
Date: Sun, 21 Dec 2025 00:30:01 +0000
Message-ID: <472353.r3601373867@nixpkgs.nixlore.dev>
In-Reply-To: <472353@nixpkgs.nixlore.dev>
References: <472353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472353#pullrequestreview-3601373867
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm not familiar with `bore` and can't comment on whether you're using or configuring it correctly. I'm also not intimately familiar with NixOS systemd services. I can review general nix and module system stuff though.

I think the biggest issue is that you've decided to cleanly separate the "server" and "local" stuff into separate files. As much of the implementation is identical, this leads to a lot of duplication.

We can DRY this up by combining similar files together and explicitly handling where local/server need to be different. Or alternatively, implement "common" things in a shared file and "special" things in separate files that import the shared file.

Also, when this PR is ready to be merged (or ideally, sooner while it's being reviewed), your commits will need some cleanup. See https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions

> - Create one commit for each logical unit.
> - If you have commits `pkg-name: oh, forgot to insert whitespace`: squash commits in this case.
>   Use `git rebase -i`. See [Squashing Commits](https://git-scm.com/book/en/v2/Git-Tools-Rewriting-History#_squashing) for additional information.


In this case that essentially means:
1. `maintainers: add zsuper`
2. `nixos/services/bore: init`
3. `nixos/tests/bore: init`
