From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ci: nixpkgs-vet's ratchet checks and the merge queue's HEADGREEN setting interact poorly
Date: Sun, 30 Aug 2026 01:25:34 +0000
Message-ID: <557869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557869
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will use #501590 as an example. This was a PR that [had green CI](https://github.com/NixOS/nixpkgs/actions/runs/23340075162/job/67891336698?pr=501590) when it was first run, but `nixpkgs-vet` additions to the rachet in the interim caused `nixpkgs-vet` to [fail in the queue](https://github.com/NixOS/nixpkgs/actions/runs/33284801514/job/99186037740).

But the merge went through, because we have [the `HEADGREEN` `MergeQueueMergingStrategy`](https://docs.github.com/en/graphql/reference/pulls#enum-mergequeuemergingstrategy) selected (which allows failing PRs that are fixed by a subsequent PR to be merged together with that PR), and because `nixpkgs-vet` passed on the next PR in the queue (#495506, [workflow run](https://github.com/NixOS/nixpkgs/actions/runs/33284871052)) (as the new PR passed the ratchet check).

No great options for what to do about this occur to me:
* `HEADGREEN` is legitimately useful; it helps greatly when GitHub is failing randomly (i.e. most of the time). So disabling it seems like it will be worse than living with this issue.
* Making `nixpkgs-vet` fail in subsequent PRs in the merge group in such cases (by passing it the "real" base commit) will also remove the other PR from the queue, even if it's good.
* Introducing new instances of a pattern that is subject to the rachet isn't great. On the plus-side, this problem will tend to go away over time (as new PRs are created using newer versions of `nixpkgs-vet`).

What I really want is a way to designate that a failure is "real" and should not be ignored even if a subsequent PR is passing. But I don't think that exists?

Cc @NixOS/nixpkgs-ci

---
GitHub: https://github.com/NixOS/nixpkgs/issues/557869
