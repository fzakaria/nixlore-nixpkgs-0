From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Consider auditing pushes to PR branches in CI
Date: Mon, 27 Apr 2026 00:50:07 +0000
Message-ID: <513833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513833
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GitHub audit log lets us query actions taken in the NixOS organization for a given user or API token over the past 6 months (or longer, if we start [archiving the logs](https://github.com/NixOS/org/issues/249)).

This would be great for auditing a leaked credential like in [GHSA-67f2-674w-6g63](https://github.com/NixOS/nixpkgs/security/advisories/GHSA-67f2-674w-6g63)! Unfortunately, write access to Nixpkgs doesn’t just grant privileges in the NixOS organization: due to the “Allow edits and access to secrets by maintainers” setting, committers also have write access to PR branches in forks, and those writes just… don’t appear in the organization audit log, at all.

Due to the merge bot, this could be used as a sneakier way to get malicious code into Nixpkgs than a direct merge. (It’s not much of a threat model in the absence of the merge bot, since PRs otherwise require write access to merge anyway.)

I think it would be good to have some form of durable logging for pushes to PR branches that’s easier to query. For the audit of GHSA-67f2-674w-6g63, we had to query all merge bot merges after the start of the risk period, but also *all potentially‐mergeable PRs that could have been pushed to during the risk period*, which was very slow and miserable.

Sadly, it’s a little annoying to query for this: force push events are attributed in the PR timeline, but regular push events aren’t, and if you push commits forged to another user, it’s their username that shows up in the timeline. The [list repository activities](https://docs.github.com/en/rest/repos/repos?apiVersion=2026-03-10#list-repository-activities) endpoint is pretty good, and was used in the audit, but unfortunately [the merge queue ruins it](https://github.com/NixOS/nixpkgs/issues/513827) – it’s admittedly not too likely that people have forks of Nixpkgs with merge queue on their PR branches, but it would be good to be comprehensive.

I’m also not sure how would be best to implement this: the obvious thought is to query for this kind of thing in our GitHub Actions CI and then push the relevant logs somewhere else where they can be durably stored and queried, but the ability for committers to cancel CI jobs makes this a bit awkward. We could do it as part of the merge queue jobs, and [prevent most committers from bypassing the merge queue checks](https://github.com/NixOS/nixpkgs/issues/513826), but then we’d only be able to query for potential exploitation when it’s merged later on, rather than doing an audit at the point of learning about a compromise.

Perhaps this is something we should just do as a periodic job over all PRs, like our various labelling jobs. Committers can cancel individual runs of those, but they’ll inevitably end up running again the next day; it would be very conspicuous to keep cancelling them over and over, and even if you did, it’d only take a single run after a compromised credential is revoked to fix it.

(Tangentially, it would probably be a good idea to ensure that any further expansion of the merge bot criteria only applies to PRs opened after it was implemented, so that the exploit vector of long‐dormant “dark matter” PRs is reduced.)

cc @NixOS/nixpkgs-ci

---
GitHub: https://github.com/NixOS/nixpkgs/issues/513833
