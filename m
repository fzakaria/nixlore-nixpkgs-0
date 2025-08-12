From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/minfeatures: init from minver.nix
Date: Tue, 12 Aug 2025 19:25:46 +0000
Message-ID: <433057.c3180711658@nixpkgs.nixlore.dev>
In-Reply-To: <433057@nixpkgs.nixlore.dev>
References: <433057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433057#issuecomment-3180711658
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn’t this mean that a PR “a: 1 → 2” merged into a branch that gained a commit “b: 3 → 4” since the CI run on the PR would be considered to differ between Nix and Lix, because the Nix eval has “b: 4 → 3” relative to the Lix one?

No, the logic that we currently use stays the same: We always compare Eval results between the test merge commit and its first parent. It's just that the parent's Eval results have been created via push event before, but then will be via the merge_queue event.

Look at it as two separate changes:
- We first change Nix to Lix on push events. PR events stay the same. At this stage we run both Nix and Lix, and we also do some kind of comparison (the regular rebuilds). However, Lix is run *after* merge, so not a requirement.
- The second change moves the push event to the merge queue. This turns Lix into a requirement. The comparison stays the same.
