From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Tue, 23 Dec 2025 09:23:47 +0000
Message-ID: <452275.c3685894605@nixpkgs.nixlore.dev>
In-Reply-To: <452275@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#issuecomment-3685894605
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also does this make available all grammars by default to helix ? Was it the case before this PR.

Before this PR all the grammars were available because they were downloaded from a pre-compiled release.
Now they are still all available because I've manually added them all to nixpkgs.
If a new version adding grammars not in nixpkgs is released, then the update script will correctly creates the lockfile, the evaluation of the derivation will succeed but the build will fail saying that the expected number of derivaitons don't match (just added this).
Or this should be an eval error (with `assert`?), I have no idea how the update machinery in nixpkgs would behave if this was an eval error.

> Would be interested in having from helix users as well.

I pinged maintainers several times without luck but other people approved the changes (after several iterations) and my only changes since then are only related to the grammars, not how I was using them in helix.

> It might speed up the process if you take these commits in another PR we can merge

If necessary I'll do it but if possible I would avoid, IMO it makes sense that they are in the same PR since they are being used only by helix at the moment. However I understand it would help the merge process.
