From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Consider requiring commit signing for committers
Date: Mon, 27 Apr 2026 00:48:22 +0000
Message-ID: <513832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513832
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve historically been fairly sceptical about the utility of commit signing for various reasons – they give you information about who made a commit, but not what its intent was or what stage of readiness it’s in, and they don’t work well when branches are rebased or commits are modified by others – and have generally found [signed pushes](https://people.kernel.org/monsieuricon/signed-git-pushes) and [transparency logs](https://people.kernel.org/monsieuricon/introducing-the-kernel-org-git-transparency-log) more compelling.

*However,* I can’t deny that @Scrumplex’s diligent signing of all of his commits was a *tremendous* help in automatically establishing trust in a large number of PRs when writing the audit code for [GHSA-67f2-674w-6g63](https://github.com/NixOS/nixpkgs/security/advisories/GHSA-67f2-674w-6g63).

I don’t think we’d ever expect that drive‐by contributors and maintainers all sign their commits, but it might be worth thinking about whether it makes sense to incrementally move in the direction of expecting Nixpkgs committers to do so. In particular, the merge bot places trust in PRs authored by committers; those are already bound to GitHub authentication credentials in opening the PR, but the commits themselves don’t record that provenance. Making it expect valid signatures on the commits of such PRs before allowing merge might be a decent nudge here, if we decide it’s a good idea to do so.

Long‐term key management does suck, though. I’m not sure if there’s a nice [Sigstore](https://www.sigstore.dev/)‐style story for something we could do with more ephemeral tokens here. But realistically we’re all managing SSH keys for pushing anyway, so using one for commit signing shouldn’t be too much of a burden. Also every kind of Git security scheme sort of sucks because of SHA‐1 and I really hope GitHub implements SHA‐256 some day and that we can do some kind of reasonable migration to it :(

Prior discussion: https://github.com/NixOS/rfcs/pull/34, https://github.com/NixOS/rfcs/pull/100.

cc @NixOS/nixpkgs-ci

---
GitHub: https://github.com/NixOS/nixpkgs/issues/513832
