From: "encode42" <encode42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modrinth-app-unwrapped: fix build; turbo-unwrapped: 2.11.7 -> 2.11.10
Date: Thu, 12 Nov 2026 05:35:58 +0000
Message-ID: <584442.c6815643672@nixpkgs.nixlore.dev>
In-Reply-To: <584442@nixpkgs.nixlore.dev>
References: <584442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584442#issuecomment-6815643672
X-GitHub-Login: encode42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `gitbutler` (specifically `libgit2`) is failing to build on darwin, seems to be related to #569348 rather than this. Happens during testing, wouldn't be surprised if it's already been fixed on master, relevant logs:
```
worktree::worktree.....................................

  1) Failure:
checkout::icase::overwrites_links_for_folders_when_forced [/nix/var/nix/builds/nix-96065-3262380153/source/tests/libgit2/checkout/icase.c:234]
  Function call failed: (git_checkout_tree(repo, obj, &checkout_opts))
  error -12 - invalid path for filesystem '/nix/var/nix/builds/nix-96065-3262380153/libgit2_tests_zrYOJQ/0488ad57/testrepo/a/': Invalid argument
```
Otherwise,

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 584442`
Commit: `af413ca247c7f28bc042ce6d45e8fbcbec002927`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- gitbutler

  :white_check_mark: 5 packages built:

- modrinth-app
- modrinth-app-unwrapped
- perses
- turbo
- turbo-unwrapped
