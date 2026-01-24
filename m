From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mismatch between build-time and runtime for some Emacs builtin packages
Date: Sat, 24 Jan 2026 22:28:40 +0000
Message-ID: <483425.c3795646603@nixpkgs.nixlore.dev>
In-Reply-To: <483425@nixpkgs.nixlore.dev>
References: <483425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483425#issuecomment-3795646603
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If packages list problematic packages as dependencies, it usually mean they depend on newer versions of problematic packages.  So it's probably better to always use external (newer) problematic packages.

---
re @AndersonTorres

I do not see why deleting builtin packages from Emacs is related here.  They will be shadowed by external packages.

EDIT: Oh, it is related when considering other builtin packages depending on problematic packages.

The eglot example is outdated.  I think generally it holds that external packages (thoses on ELPAs) are newer than builtin ones.

> treat such mismatches as upstream bugs

I disagree.

Say C is a problematic package and package A and B depends on it.  A works with the builtin C, so it does not list C as a dependency.  B needs a newer version of C so it lists C as a dependency with a minimal version.  There is no upstream bug in this case.  But nix users installing A and B together may experience runtime error caused by C.

This example is real: A=consult, B=eglot, C=flymake.

EDIT: if by upstream bug you mean bugs in C, I kinda agree.  What I do not agree is that's bug in A or B.
