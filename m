From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Create bore nixos module
Date: Tue, 23 Dec 2025 01:47:39 +0000
Message-ID: <472353.c3684754159@nixpkgs.nixlore.dev>
In-Reply-To: <472353@nixpkgs.nixlore.dev>
References: <472353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472353#issuecomment-3684754159
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are a few commits that touched module files _and_ test files. What should I do in that case?

Rewriting git history can get tricky in that scenario. There are lots of fancy techniques, depending on your exact scenario and preferred workflow.

The _simplest_ approach is to kinda start from scratch.
```sh
# Replace <base_commit> with the commit before your PR
# This will remove your commits, but keep their changes in the worktree
$ git reset --mixed <base_commit>

# Now you've reset the commits, you can re-create them...

# You can use `-p` to add individual hunks of a file
$ git add -p

# Or just add specific files or folders
$ git add nixos/tests
$ git commit -m "nixos/tests/bore: init"

# If you can copy the original commit's SHA hash,
# you can also re-use their commit message automatically,
# using --reuse-message or --reedit-message:
$ git add maintainers
$ git commit --reedit-message a9c9d68ebab918830489f8949f6a216ee215db2f
```
If you ever think you've lost a commit, check the `git reflog`.
