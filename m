From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Clarify our stance on `nixpkgs-review`
Date: Fri, 18 Jul 2025 14:51:22 +0000
Message-ID: <426408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426408
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While working on shortening the PR template, the topic of `nixpkgs-review` came up.As you can tell, I'm opinionated. But - doing my best to be objective - here's a quick summary of people's opinions as I understand them.

# `nixpkgs-review` good
1. Our existing CI checks only determine if the package produces a different derivation - not if it actually functions[^1].
2. `nixpkgs-review` lets the contributor check that the PR works on other systems and doesn't break dependencies of the package[^2].
# `nixpkgs-review` bad
1. Some people simply can't run nixpkgs-review on their local machine due to memory limitations[^3]. See https://github.com/Mic92/nixpkgs-review/issues/103. 
2. As an alternative to alleviate memory issues, `nixpkgs-review-gha` provides the ability to automate this through Github Actions. This fixes the problem of not having enough RAM, but requires this automation to actually exist. This automation is a bit too performance-heavy to add to nixpkgs, given that Github is already being very nice to us with our existing automation[^4].
3. Most PRs are for leaf packages, where dependencies aren't a concern[^4].

[^1]: https://github.com/NixOS/nixpkgs/pull/425831#discussion_r2211340410
[^2]: https://github.com/NixOS/nixpkgs/pull/425831#discussion_r2210984957
[^3]: https://github.com/NixOS/nixpkgs/pull/425831#pullrequestreview-3030883396
[^4]: https://github.com/NixOS/nixpkgs/pull/425516#discussion_r2213903580

I'd love to facilitate more discussion in this issue, so we can come to an agreement before making further changes.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/426408
