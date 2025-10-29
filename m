From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.packagesFromDirectory`: restore `recurseIntoDirectory` argument
Date: Wed, 29 Oct 2025 00:50:26 +0000
Message-ID: <437251.c3459208734@nixpkgs.nixlore.dev>
In-Reply-To: <437251@nixpkgs.nixlore.dev>
References: <437251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437251#issuecomment-3459208734
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Taking a closer look, I think I found the source of confusion: In the original PR https://github.com/NixOS/nixpkgs/pull/359984, the `recurseIntoDirectory`/`recurseArgs` arguments were at first included, and I'm guessing you updated your Nixpkgs version to include such a version of the PR. However in a review by me and @hsjobeki (https://github.com/NixOS/nixpkgs/pull/359984#pullrequestreview-2546981448) where we struggled to understand and see the motivation for these arguments, we requested them to be removed to keep the scope of the PR smaller. This was done as requested and the PR was subsequently merged, so the main branch never actually pointed to a commit that included those arguments!

While `lib` has strong backwards-compatibility requirements, this is at most on a per-PR / branch head basis, because that's what CI is based on, and at least on a per-stable NixOS release basis, because that's how most users get updates (master is nixos-_unstable_ after all). Intermediate commits of a PR however are never enforced to even pass CI (even though it would be great for bisection).

So, we can't be accusing anybody of breaking a lib interface, neither the original author of the patches @nicoonoclaste nor @katexochen.

---

I suggest this to move forward:
- At least update the PR description and commit messages, or even better create a new PR, to make it clear from a glance that the motivation doesn't come from fixing a regression.
- Create draft test cases for _all_ the use cases that you'd like to have supported. While the test case in this PR is good, you mention a different use case in the PR description.
- Consider different approaches of fulfilling the test cases, preferring simplicity over extra (atm unneeded) flexibility.
- Also we should drop all snark, it doesn't really help :wink:
