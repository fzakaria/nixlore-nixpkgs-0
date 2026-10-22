From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia: remove EOL versions
Date: Thu, 22 Oct 2026 03:20:07 +0000
Message-ID: <575879.r5608876940@nixpkgs.nixlore.dev>
In-Reply-To: <575879@nixpkgs.nixlore.dev>
References: <575879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575879#pullrequestreview-5608876940
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please don't land this. Let me repeat what I said on a [similar PR](https://github.com/NixOS/nixpkgs/pull/467579#pullrequestreview-3537232097) last December (when the proposal was to remove 1.11 in favor of 1.12):

---

I'd be against this. Julia 1.12 only came out a couple months ago. I believe 1.11 is still widely used. As 1.11 costs us very little maintenance burden, I'd vote to keep it around for at least several months more so that users who want to run against the latest Nixpkgs won't be forced to abruptly upgrade their projects. 

FWIW, official Julia sources do not use the term "EOL" and I'm less inclined to trust unofficial sources like `endoflife.date`. That site says that 1.11 became "EOL" at exactly the same moment that 1.12 was released! That doesn't make sense as a way for packagers to decide when to drop a widely used package.

Furthermore, the Julia release process [blog post](https://julialang.org/blog/2019/08/release-process/) specifically lists using a no longer actively supported version as a valid thing to do for a "very low risk tolerance" user:

> **Very low risk tolerance**: "I’m extremely risk averse. I never upgrade Julia (or anything) except for critical bug fixes and security issues. I run a version of Julia that’s no longer actively supported, but it’s the last release of a former LTS branch so has a double-digit patch number and has been really thoroughly debugged.

I'd suggest to revisit this after some time passes or if some security vulnerability comes along that upstream isn't planning to patch.
