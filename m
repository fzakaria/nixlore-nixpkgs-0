From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "fetchgit: take `postCheckout` to allow gathering revision and commit metadata without leaving `.git`"
Date: Tue, 23 Dec 2025 20:37:00 +0000
Message-ID: <473619.c3687906529@nixpkgs.nixlore.dev>
In-Reply-To: <473619@nixpkgs.nixlore.dev>
References: <473619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473619#issuecomment-3687906529
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From a small sample, it looks like the repositories that have been affected here are ones that are using `deepClone` and therefore implicitly `leaveDotGit`. Per https://nixos.org/manual/nixpkgs/stable/#fetchgit, this should only be used for testing purposes unless the `.git` directory is removed in the `postFetch` phase, and per #8567 the `.git` directory is known to be non-deterministic even without any changes in the fetcher.

IMVHO, the fix here is not to back this change out: backwards-incompatible changes are sometimes necessary, particularly when they're to function that is explicitly unstable. The correct fix here is for the affected derivations to make use of the new `postCheckout` hook to get a stable derivation without the `.git` directory being included in the output.

That being said, I think there should be a release note for this change to direct people to use `postCheckout` rather than `leaveDotGit`. And possibly, as I suggested in #8567, adding an evaluation warning anywhere `leaveDotGit` is still used.
