From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] CONTRIBUTING: document reverts and merge disagreements
Date: Mon, 16 Nov 2026 16:04:39 +0000
Message-ID: <589077.patch.333331de9dae@nixpkgs.nixlore.dev>
In-Reply-To: <589077@nixpkgs.nixlore.dev>
References: <589077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589077/commits/333331de9daeb1551e6e2b221d66da4a990450c5
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We come back to the same question after each argument: how could we have
handled this better? Senior Nixpkgs contributors studied this problem.
Alas, the process lives in folklore.

The history of the repository shows that mechanical reverts are mostly
understood. Social reverts are not.

Method: find each commit whose first line starts with `Revert` in all
refs (5 711 commits). Read the `This reverts commit <sha>` trailer
to find the commit that each revert undoes.

  Reverts in the tree
    Commits whose first line starts with `Revert`  5 711
      written as `Revert "…"`                      5 551
      written in another form                        160
      with the commit that they undo               4 356

  Time between the reverted commit and the revert
    less than a minute                              29
    less than an hour                              423
    less than a day                              1 273
    less than a week                             2 267
    less than a month                            3 218
    less than a year                             4 007
    more than a year                               104

  Chains: a revert whose target is also a revert
    Depth 2                                        222
    Depth 3                                         12
    Depth 4                                          3
    Last depth 3                            2022-02-08
    Last depth 4                            2020-12-28

The same two trends for each year:

  Year   Reverts   Chains   Share   With reason
  2018       460       26    5.7%         60.7%
  2019       364       27    7.4%         61.0%
  2020       504       40    7.9%         63.1%
  2021       398       18    4.5%         51.5%
  2022       396       21    5.3%         47.0%
  2023       582       23    4.0%         43.0%
  2024       632        0    0.0%         42.6%
  2025       523        1    0.2%         30.8%
  2026       417        2    0.5%         28.1%

"With reason" gives the percentage of reverts with message text after
the trailer. The value for all the years together is 50.7%.

These rules also targets the rate of revert rationale that we had in the
past, which qyliss started as far as I remember.

- Give the reason of each revert.
- Immediately revert a change that breaks `master`, with no ceremony.
- For all the other changes, open a revert pull request and let one day
  for the discussion.
- The affected area and the people inside it make the decision. The
  position of the person who merges does not make it.
- A revert of a revert is always a pull request with an approval from a
  person who is not part of the disagreement. You must find that person
  and be in agreement with them.
- Escalate a disagreement that continues to the committers as a group,
  for example in the Matrix channels, where you ask for guidance and
  help. Do not turn the disagreement into a competition about who
  presses merge last.

Escalation uses areas and implicit teams, it does not use positions. A
seat in the SC does not give a mandate to override a technical decision,
and it does not give a mandate to override community consensus.

Counting methodology:

- the commit date is the time basis
- `git log --grep='^Revert'`
---
 CONTRIBUTING.md | 114 ++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 114 insertions(+)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index 587ae1a55334..08a6064eeba6 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -354,6 +354,9 @@ Required status checks prevent PRs that fail them ("PR / ..." jobs) from being m
 
 For other pull requests, please see [I opened a PR, how do I get it merged?](#i-opened-a-pr-how-do-i-get-it-merged).
 
+You are responsible for the changes that you merge.
+Refer to [Reverting changes][revert] to undo a change, and to [When committers disagree][merge-disagreement] when you and another committer disagree.
+
 In case the PR is stuck waiting for the author to apply a trivial change and the author allowed members to modify the PR, consider applying it yourself.
 You should pay extra attention to make sure the addition doesn't go against the idea of the original PR and would not be opposed by the author.
 
@@ -584,6 +587,114 @@ If a contributor does not want committers to push to their branch, they must unc
 > [!WARNING]
 > Committers: Branches created via `gh pr checkout` can't be pushed with `--force-with-lease`, so do a sanity check before pushing.
 
+### Reverting changes
+[revert]: #reverting-changes
+
+A revert (as generated by `git revert`) undoes a change that is already in the tree.
+It should be used to report a defect, and to bring the tree back to a state that worked.
+
+> [!IMPORTANT]
+> If a change works as it was reviewed, and you are not in agreement with it, do not revert it.
+> Refer to [When committers disagree][merge-disagreement].
+
+A revert is justified in the following cases:
+
+- The change breaks evaluation, a build, or a NixOS test.
+- The change breaks the channels or Hydra, or it blocks CI for other contributors.
+- The change introduces a security exposure.
+- The change breaks a valid use case, or a public interface on which the users rely.
+  Examples include [public library functions](./lib), [module options](./nixos), and package `passthru` attributes.
+- The change causes data loss, or it breaks existing user configuration and a fix cannot wait.
+- The change is in violation of a documented policy.
+
+> [!NOTE]
+> Write the reason of the revert in the commit message.
+> Refer to the pull request or to the commit that you revert.
+> `This reverts commit <sha>.` alone does not give the reason.
+
+There are two timelines.
+
+- The change breaks `master` at this moment.
+  Revert it immediately.
+  Do not wait for the reviews, nor for the CI to finish.
+  Notify the author, the reviewers, and the maintainers of the area within one day.
+  Then open a pull request with a fix, or a pull request that reverts the revert.
+- Nothing is broken at this moment.
+  Open a revert pull request.
+  Explain the problem, and refer to this section.
+  Give the author and the reviewers of the original change at least 24 hours to answer.
+  Wait a little longer when the original change is old and it has many reviews.
+  Do not revert a change to the documentation or to the policy on the same day.
+
+> [!TIP]
+> The area that the change affects makes the decision.
+> The rank of the person who reverts does not give authority over this decision.
+> For packages and modules, the maintainers and the entries in [`ci/OWNERS`](./ci/OWNERS) make the decision.
+> For documentation and policy, the documentation team together with the committers make the decision, as described in [When committers disagree][merge-disagreement].
+> [`maintainers/README.md`](./maintainers/README.md#definition-and-role-of-the-maintainer) describes the priority of a maintainer on their own packages.
+> This priority applies within the area of the maintainer, and a stated reason and a notice to the author remain necessary.
+
+### When committers disagree
+[merge-disagreement]: #when-committers-disagree
+
+Two committers can disagree about whether a change belongs in Nixpkgs.
+Do not merge harder, and do not revert harder.
+Do not merge or revert the work of the other person to win the argument.
+
+Escalate in this order.
+After the escalation, stop the merges in the disputed area.
+
+1. The affected area.
+   The maintainers, the documentation team and the entries in [`ci/OWNERS`](./ci/OWNERS) know their area the best.
+   Their judgement applies.
+2. The committers as a group.
+   Open a thread in the [`NixOS/nixpkgs-committers`](https://github.com/NixOS/nixpkgs-committers) repository and describe the disagreement.
+   Keep the thread open for comments for at least one week.
+   Write the decision in that repository, so that the next disagreement can refer to it.
+3. The community team.
+   Harassment, personal attacks and repeated disregard for this process are [Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) matters.
+
+Most disagreements do not need step 2.
+A social decision requires a reasonable amount of community consensus.
+Use one of these forms of consensus:
+
+- Every party approves the decision.
+- Nobody involved objects in the thread any more.
+- The pull request has a large number of supporting reactions and a large number of approvals from committers.
+
+There is no fixed threshold, because the weight of a reaction depends on the person who reacts and on the change.
+A few reactions without an approval from a committer are not consensus.
+A decision that counted only the people who were awake that day is not consensus.
+The people who live with the decision, and the people who own the area, must be part of it.
+
+> [!NOTE]
+> A position does not give authority over a disputed technical decision.
+> This includes a position in the Steering Committee, in a team, and in the commit-bit delegation.
+> Commit access is delegated trust to make changes that the project accepts.
+
+While a disagreement is open, the tree keeps the last state that was agreed on.
+[Reverting changes][revert] still applies.
+Immediately revert a change that breaks `master`.
+
+> [!WARNING]
+> Repeated disregard for this process is a question of committer conduct.
+> The [`nixpkgs-committers`](https://github.com/NixOS/nixpkgs-committers) repository remains the source of truth regarding committers conduct.
+
+### No revert wars
+[no-revert-wars]: #no-revert-wars
+
+A revert of a revert must state what changed since the original revert.
+It must also refer to this section.
+This rule does not apply to a mechanical revert-of-revert in [Reverting changes][revert].
+The revert of a revert requires an approval from a person who is not part of the disagreement.
+Do not self-merge it.
+If the disagreement continues after this one cycle, stop the reverts and escalate as described in [When committers disagree][merge-disagreement].
+
+> [!IMPORTANT]
+> A revert of freshly merged work of another committer is a controversial action, also when the revert is correct.
+> Ask the affected area for a review before you merge.
+> Do not self-merge it.
+
 ## Code conventions
 [code-conventions]: #code-conventions
 
@@ -911,6 +1022,9 @@ As mentioned previously, it is unfortunately perfectly normal for a PR to sit ar
 Please don't blow up situations where progress is happening but is merely not going fast enough for your tastes.
 Honking in a traffic jam will not make you go any faster.
 
+This also applies to disagreements between committers.
+If somebody reverted your change, or if you disagree with a decision of another committer, use [When committers disagree][merge-disagreement].
+
 # Automation/AI policy
 
 Every contribution to Nixpkgs and related development venues, including code, documentation, and communication on GitHub and Matrix, must have a **responsible person in the loop** who is accountable for that contribution and reviews it before submission, and must **transparently disclose** any non‐trivial use of automation to produce it, including but not limited to LLM‐based AI tools.
