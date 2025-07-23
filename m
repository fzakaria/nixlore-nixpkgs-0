From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] workflows/eval: compare eval consistency and performance between Lix / Nix versions
Date: Wed, 23 Jul 2025 11:30:04 +0000
Message-ID: <427724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427724
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I extended the approach I used here to compare performance between Nix versions to run automatically in CI and also confirm Eval consistency as described in https://github.com/NixOS/nixpkgs/pull/428076#issuecomment-3151464867.

~~The first two commits are from #432286 right now, to be discussed and merged there.~~ The last commit is only temporary, to be dropped before merge: It triggers the full eval for all versions, to be able to review the results in this PR.

The results are available in the PR summary page.

---

Original PR body:

With the announcement of Nix 2.30 having considerably lower memory consumption during Eval, I wanted to see whether this would give us any performance improvement for Eval in CI. The idea would be that lower memory consumption could allow bigger chunkSizes, which would speed up Eval.

Another observation I made recently in #427434, where Nix 2.28 / Nix 2.29 took 9x longer to build the tarball than Lix or Nix 2.30, made me curious whether there were any differences between the different versions / implementations as well.

## Things done

I ran a matrix job of 70 eval jobs in `pull_request` context here. I only evaluated for `--evalSystem x86_64-linux`, because that's the longest of the 4 platform jobs. I ran with different chunk sizes and different versions of nix. Results, see below.

The reported numbers are the times the eval *step* takes. The jobs don't run to completion, but all fail, because they create conflicting artifacts.

## Conclusion

**Nix 2.30 is faster - we need to use it for Eval!**

cc @NixOS/nixpkgs-ci

---
GitHub: https://github.com/NixOS/nixpkgs/pull/427724
base-commit: 18ee56ea9763ff1442fb9e3833a0a9cbdc47bcbd
