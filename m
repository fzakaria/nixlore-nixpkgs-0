From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] .github: Bump korthout/backport-action from 4.4.0 to 4.5.0
Date: Fri, 01 May 2026 13:06:19 +0000
Message-ID: <515476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515476
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [korthout/backport-action](https://github.com/korthout/backport-action) from 4.4.0 to 4.5.0.

Release notes
*Sourced from korthout/backport-action's releases <https://github.com/korthout/backport-action/releases>.*
<blockquote>
<h2>Backport-action v4.5.0</h2>
<h2>What's Changed</h2>
This release introduces a new `comment_style` <https://github.com/korthout/backport-action#comment_style> input with two options:

- **`legacy`** (default): one comment per target branch. This is the same behavior as you know from previous versions.
- **`summary`**: a single comment per workflow run that updates progressively as each target is processed. It links back to the workflow run, shows a status table for every target, and includes recovery hints for known failure modes (e.g. push permission denied, cherry-pick conflicts).

Here's what a `summary` comment looks like mid-run:
<blockquote>
Backport-action <https://github.com/korthout/backport-action> is backporting this pull request in workflow run 15439584062 <https://github.com/korthout/backport-action/actions/runs/15439584062>.
<table>
<thead>
<tr>
<th>Target</th>
<th>Status</th>
</tr>
</thead>
<tbody>
<tr>
<td>`stable/8.7`</td>
<td>:white_check_mark: Created #612 <https://redirect.github.com/korthout/backport-action/issues/612></td>
</tr>
<tr>
<td>`stable/8.6`</td>
<td>:warning: Drafted with conflicts #613 <https://redirect.github.com/korthout/backport-action/issues/613></td>
</tr>
<tr>
<td>`stable/8.5`</td>
<td>:x: Failed</td>
</tr>
<tr>
<td>`stable/8.4`</td>
<td>:heavy_minus_sign: Skipped (PR already exists)</td>
</tr>
<tr>
<td>`stable/8.3`</td>
<td>:hourglass: Pending</td>
</tr>
</tbody>
</table>

Tried to cherry-pick commits onto `stable/8.5`, but the cherry-pick failed.
Please cherry-pick the changes locally and resolve any conflicts.
<pre lang="bash">`git fetch origin stable/8.5
git worktree add -d .worktree/stable/8.5 origin/stable/8.5
cd .worktree/stable/8.5
git switch --create &lt;backport-branch-name&gt;
git cherry-pick -x a1b2c3d e4f5g6h
`</pre>

</blockquote>
Opt in by adding `comment_style: summary` to your workflow:
<pre lang="yaml">`- uses: korthout/backport-action@v4.5.0
  with:
    comment_style: summary
`</pre>
I'd love feedback on `summary` while it's opt-in. Drop a comment on #611 <https://redirect.github.com/korthout/backport-action/issues/611> with anything that's confusing, missing, or broken. Once it's proven stable in real workflows, I plan to make it the default and deprecate `legacy` in a future major release.

- Add summary comment style by `@​korthout` <https://github.com/korthout> in korthout/backport-action#611 <https://redirect.github.com/korthout/backport-action/pull/611>

<h2>Updated dependencies</h2>

- Update korthout/backport-action action to v4.4.0 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#606 <https://redirect.github.com/korthout/backport-action/pull/606>
- Update dependency `@​actions/github` to v9.1.1 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#614 <https://redirect.github.com/korthout/backport-action/pull/614>

</blockquote>
... (truncated)

Commits

- `7c3f6cd` <https://github.com/korthout/backport-action/commit/7c3f6cd5843cac11bc59a04a1b7699af93261670> dist: release 4.5.0
- `87a29c6` <https://github.com/korthout/backport-action/commit/87a29c62a013c9a1c57f4b8c1eadca6c9328863e> dist: build new artifacts
- `0ee69ba` <https://github.com/korthout/backport-action/commit/0ee69ba6ee6ee93509f9f673cdc6a8df0ab1eb65> Merge pull request #611 <https://redirect.github.com/korthout/backport-action/issues/611> from korthout/korthout-415-summary-comment-2
- `1db2c6e` <https://github.com/korthout/backport-action/commit/1db2c6ede33d5853a2ecb27d6bc3ed4ac98806c7> test: assert summary updates target the created comment id
- `716c6c8` <https://github.com/korthout/backport-action/commit/716c6c831132671309f96d4fcecf5f3eda27437e> test: tighten progressive-update assertions to count markers
- `a5c7207` <https://github.com/korthout/backport-action/commit/a5c7207868273202aef22652df7a33e4bd804048> test: bind details blocks to targets in multi-failure case
- `bb51aed` <https://github.com/korthout/backport-action/commit/bb51aed8a8515e53c836c12a166b06b06483acb2> test: tighten and reorganize comment-formatter tests
- `e24e1e6` <https://github.com/korthout/backport-action/commit/e24e1e62a5eb4d562970bfb6022f137db577bba1> style: fix typos and GitHub branding in comment formatters
- `8beb4f8` <https://github.com/korthout/backport-action/commit/8beb4f817f0341595983a6cff5a3833d2d4bf46f> fix(summary): distinguish total vs partial failure in intro
- `188e2dc` <https://github.com/korthout/backport-action/commit/188e2dce35b28813dd72e7756b4ad241a4ac1102> Merge pull request #621 <https://redirect.github.com/korthout/backport-action/issues/621> from korthout/renovate/lock-file-maintenance
- Additional commits viewable in compare view <https://github.com/korthout/backport-action/compare/ad30f01dbe543be4a24431001c38f3617af8c745...7c3f6cd5843cac11bc59a04a1b7699af93261670>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=korthout/backport-action&package-manager=github_actions&previous-version=4.4.0&new-version=4.5.0)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

Dependabot will resolve any conflicts with this PR as long as you don't alter it yourself. You can also trigger a rebase manually by commenting `@dependabot rebase`.

[//]: # (dependabot-automerge-start)
[//]: # (dependabot-automerge-end)

---

Dependabot commands and options
You can trigger Dependabot actions by commenting on this PR:
- `@dependabot rebase` will rebase this PR
- `@dependabot recreate` will recreate this PR, overwriting any edits that have been made to it
- `@dependabot show <dependency name> ignore conditions` will show all of the ignore conditions of the specified dependency
- `@dependabot ignore this major version` will close this PR and stop Dependabot creating any more for this major version (unless you reopen the PR or upgrade to it yourself)
- `@dependabot ignore this minor version` will close this PR and stop Dependabot creating any more for this minor version (unless you reopen the PR or upgrade to it yourself)
- `@dependabot ignore this dependency` will close this PR and stop Dependabot creating any more for this dependency (unless you reopen the PR or upgrade to it yourself)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/515476
base-commit: acd02b8771d0546f96ee281ac45c3a6f81b9bfba
