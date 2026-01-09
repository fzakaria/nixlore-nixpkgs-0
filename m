From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] meta.problems: Custom package problems [RFC127]
Date: Fri, 09 Jan 2026 21:23:51 +0000
Message-ID: <478539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478539
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR implements [RFC127](https://github.com/NixOS/rfcs/blob/master/rfcs/0127-issues-warnings.md), originally based on @piegamesde's initial implementation in https://github.com/NixOS/nixpkgs/pull/177272 and @AkechiShiro's follow up to add some tests in https://github.com/NixOS/nixpkgs/pull/338267.

This PR improves over the above by:
- Optimising performance, ending up with [this difference](https://github.com/NixOS/nixpkgs/actions/runs/20869227112?pr=478539#summary-59967514647), most notably:
  - gc.totalBytes: +0.3781%
  - nrFunctionCalls: +0.7062%
  - nrLookups: +3.8620%
  - nrPrimOpCalls: +1.0484%
  - nrThunks: +0.6940%
- Adding more tests, achieving pretty much complete code coverage of what was added

## Things done
- [x] Tests, runnable with `nix-build -A tests.problems`
- [x] Docs
- [x] Added myself as code owner to relevant files

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/478539
base-commit: a0b9b94a4168ed9a78ecab85e2d8be13e5c31f1c
