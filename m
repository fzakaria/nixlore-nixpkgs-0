From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: backport loaddefs-gen fixes
Date: Sat, 07 Nov 2026 07:48:25 +0000
Message-ID: <583977.c6704102078@nixpkgs.nixlore.dev>
In-Reply-To: <583977@nixpkgs.nixlore.dev>
References: <583977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583977#issuecomment-6704102078
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it seems that you’ve branched this PR off from `master`. Could you please rebase it onto `nixpkgs-unstable` instead? See [^1] for the rationale[^2].

EDIT: To be clear, the target branch for this PR is, and should remain, `master`; it’s just the starting point that should be updated. By using the last commit on `nixpkgs-unstable` as a starting point, most derivations will already be available on the Nixpkgs cache.

EDIT 2: This can be achieved by
`git rebase --onto upstream/nixpkgs-unstable $(git merge-base upstream/master HEAD)`,
or since this PR has only one commit, a simple `git cherry-pick` will do).

[^1]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-create-pull-requests
[^2]: TL;DR: “To avoid potentially having to download and build many derivations”
