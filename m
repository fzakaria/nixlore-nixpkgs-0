From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchgit subtests and fetching with `leaveDotGit = true` fails if Git has `withBreakingChanges = true`
Date: Wed, 07 Oct 2026 13:30:26 +0000
Message-ID: <571319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571319
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Git v3 breaking changes tracking issue: #567918 

Git v3 (and Git v2 when compiled with breaking changes enabled) makes several changes to the layout of the `.git` directory created in Git worktrees. One of those changes means some of our `fetchgit` tests fail, including `fetchgit.fetchTags`.

Before we can use Git v3 for `fetchgit`, we'll need to rewrite `fetchgit` to cope with this new repository structure.

Building on commit 847c87de24b991b6dacf9eb8fe8c2cd0b89d4c96 on x86_64-linux, with the following command:

    nix-build -A tests.fetchgit.fetchTags --arg overlays '[ (final: prev: { git = prev.git.override { withBreakingChanges = true; }; }) ]'

it appears the clone completes successfully, but then fails with the error `fatal: failed to resolve HEAD as a valid ref`.

**Edit**: The same failure mode affects any builds that use `leaveDotGit = true`.  This includes, for example, python3Packages.uv-dynamic-versioning.

**Edit**: I'm treating this as a tracking issue for a whole bunch of changes that will improve `leaveDotGit` behaviour. This *might* lead to deprecating `leaveDotGit`, per my comment below, but I'm hoping we'll at least get some more discussion as I start to make PRs.

- Cleaning unnecessary `.git` entries from sources:
    - [ ] _2ship2harkinian: #596034
    - [ ] lighthouse-bk64: #596026
    - [ ] tests.fetchgit, tests.fetchFromGitHub: #596048
    - [ ] uradvd: #596033

---
GitHub: https://github.com/NixOS/nixpkgs/issues/571319
