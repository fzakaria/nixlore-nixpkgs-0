From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] .github: Bump korthout/backport-action from 4.7.1 to 5.0.0
Date: Fri, 20 Nov 2026 11:24:22 +0000
Message-ID: <590821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590821
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [korthout/backport-action](https://github.com/korthout/backport-action) from 4.7.1 to 5.0.0.

Release notes
*Sourced from korthout/backport-action's releases <https://github.com/korthout/backport-action/releases>.*
<blockquote>
<h2>Backport-action v5.0.0</h2>
<h2>🎂 Six years of backport-action</h2>
Six years ago today, on November 11, 2020, the first commit of backport-action landed. What started as a small script to save us from cherry-picking by hand has grown into an action trusted by projects of all sizes. Among the public repositories using it, 137 have over 100 stars, 67 have over 1,000, 18 have over 10,000, and 4 have over 100,000. We've had 48 releases, with contributions from 24 people. And we've collected 125 stars ourselves.
Thank you to everyone who contributed code, reported an issue, shared an idea, or simply trusted this action with your backports. A new major release is a fitting way to mark the occasion. Here's to the next six years!
<h2>Breaking changes</h2>
v5 is all about improving placeholders <https://github.com/korthout/backport-action/blob/v5.0.0/README.md#placeholders>: the `${...}` values the action fills into the `pull_title` <https://github.com/korthout/backport-action/blob/v5.0.0/README.md#pull_title>, `pull_description` <https://github.com/korthout/backport-action/blob/v5.0.0/README.md#pull_description> and `branch_name` <https://github.com/korthout/backport-action/blob/v5.0.0/README.md#branch_name> templates. The default templates use them too. Most workflows won't notice a difference. If you've customized `pull_title`, `pull_description` or `branch_name`, check the notes below.
<h3>All placeholders</h3>
<h4>Every occurrence of a placeholder is replaced</h4>
A placeholder that occurs more than once in a template is now replaced everywhere. A template like `${pull_number} ... ${pull_number}` now results in `123 ... 123`, as you'd expect. Previously it resulted in `123 ... ${pull_number}`.
The same fix also changes two less common cases:

- **Placeholders inside inserted text are no longer expanded.** If the original pull request's description contains `${target_branch}`, it now appears literally instead of being replaced.
- **`$` in the original pull request's title or description is kept as written.** Previously sequences like `$$`, `$&amp;`, `$`` and `$'` were rewritten, so `echo $$ &gt; app.pid` became `echo $ &gt; app.pid`. If you worked around this, for example by doubling `$$` into `$$$$`, remove the workaround.

Fixes #435 <https://redirect.github.com/korthout/backport-action/issues/435> and #694 <https://redirect.github.com/korthout/backport-action/issues/694>.

- Substitute placeholders in a single pass by `@​korthout` <https://github.com/korthout> in korthout/backport-action#692 <https://redirect.github.com/korthout/backport-action/pull/692>

<h3>Specific placeholders</h3>
<h4>`${issue_refs}` lists the references a description refers to, once and as written, ignoring comments, code, and link text</h4>
`${issue_refs}` now reads the original pull request's description as Markdown and lists the issues and pull requests it refers to: each one once, as written there. It now ignores references in code, comments, and link text. In v4 it matched patterns in the raw text, so it missed many references and picked up some that weren't references at all.
Take this description:
<pre lang="markdown">`Fixes [#752](https://github.com/korthout/backport-action/issues/752), fixes [#753](https://github.com/korthout/backport-action/issues/753). Follow-up of https://github.com/korthout/backport-action/pull/749
and [Korthout/Backport-Action#752](https://github.com/Korthout/Backport-Action/issues/752), see also [the checkout bug](https://github.com/actions/checkout/issues/1).
<pre lang="yaml">`# not a reference: [#706](https://github.com/korthout/backport-action/issues/706)
`</pre>
&lt;!-- Closes #755 <https://redirect.github.com/korthout/backport-action/issues/755> --&gt;
`</pre>
With `pull_description: &quot;Relates to ${issue_refs}&quot;`, v4 gives `Relates to [#706](https://github.com/korthout/backport-action/issues/706) [#755](https://github.com/korthout/backport-action/issues/755)`. v5 gives `Relates to [Korthout/Backport-Action#752](https://github.com/Korthout/Backport-Action/issues/752) [#753](https://github.com/korthout/backport-action/issues/753) [korthout/backport-action#749](https://github.com/korthout/backport-action/issues/749) [actions/checkout#1](https://github.com/actions/checkout/issues/1)`.

- **Now listed:** references next to punctuation, as in `([#123](https://github.com/korthout/backport-action/issues/123))` or `Fixes [#123](https://github.com/korthout/backport-action/issues/123).`; references separated by a single space; `[GH-123](https://github.com/korthout/backport-action/issues/123)`; pull request URLs, also when followed by punctuation, a query or a fragment; and links to an issue or pull request, like `[the bug](https://github.com/owner/repo/issues/123)`.
- **No longer listed:** references in comments (`&lt;!-- ... --&gt;`), such as the instructions in a pull request template; in code (fenced, indented or inline); in HTML attributes or inside `&lt;code&gt;`, `&lt;pre&gt;` and `&lt;a href&gt;`; and in a link's text.
- **Each issue once, as written:** a template could expand to `[#1234](https://github.com/korthout/backport-action/issues/1234) [#1234](https://github.com/korthout/backport-action/issues/1234) [#1234](https://github.com/korthout/backport-action/issues/1234)`. Now each issue is listed once, in the order it first appears and in its first spelling. An issue written both as `[#123](https://github.com/korthout/backport-action/issues/123)` and in full is listed in full, so it keeps referring to the original repository.

</blockquote>
... (truncated)

Commits

- `ad272ff` <https://github.com/korthout/backport-action/commit/ad272ff24e4a8593bf18a951a154ae6af93b26b8> dist: release 5.0.0
- `6076b72` <https://github.com/korthout/backport-action/commit/6076b72944a1831ae54054aafd95a68f5c3d357c> Merge pull request #850 <https://redirect.github.com/korthout/backport-action/issues/850> from korthout/renovate/korthout-backport-action-4.x
- `f79e75c` <https://github.com/korthout/backport-action/commit/f79e75ca25e2fef0c92b17d359b729571a02282e> Update korthout/backport-action action to v4.7.2
- `9f3595a` <https://github.com/korthout/backport-action/commit/9f3595a00491aabf103ff6625935d31716f85de8> Merge pull request #848 <https://redirect.github.com/korthout/backport-action/issues/848> from korthout/korthout/release-notes-entry-order
- `5725695` <https://github.com/korthout/backport-action/commit/57256956f350a9b1082d0b771e059d37ae63aa1e> Place each release note entry after the prose about it
- `d9a6d12` <https://github.com/korthout/backport-action/commit/d9a6d124e5dbfa4c11de3d8904df9d525dced5d9> Merge pull request #847 <https://redirect.github.com/korthout/backport-action/issues/847> from korthout/korthout/release-v5
- `11ad8b8` <https://github.com/korthout/backport-action/commit/11ad8b8ec9133dfb19d4205b8f3235592e93195c> Point the README at v5
- `c16772f` <https://github.com/korthout/backport-action/commit/c16772f2fdac50638e084982e3703480aaac2d60> Merge pull request #842 <https://redirect.github.com/korthout/backport-action/issues/842> from korthout/korthout/faster-release-release-notes-s...
- `c299d6b` <https://github.com/korthout/backport-action/commit/c299d6bd742ddbfa298935f0eb376eb4f2e5668e> dist: build new artifacts
- `0b6473b` <https://github.com/korthout/backport-action/commit/0b6473b79cc0b63fc1e207ded181e4e64a6103f6> Merge pull request #803 <https://redirect.github.com/korthout/backport-action/issues/803> from bahimehdi/fix/620-excluded-merge-commits
- Additional commits viewable in compare view <https://github.com/korthout/backport-action/compare/0ebd44f9c79a4a0a171200dcdcceec3ed9ca732f...ad272ff24e4a8593bf18a951a154ae6af93b26b8>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=korthout/backport-action&package-manager=github_actions&previous-version=4.7.1&new-version=5.0.0)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/590821
base-commit: ca51f480b84b1a09c250324c6843cd70b88d7a0e
