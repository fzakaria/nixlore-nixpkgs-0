From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump actions/download-artifact from 4 to 5
Date: Mon, 11 Aug 2025 15:06:47 +0000
Message-ID: <432841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432841
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [actions/download-artifact](https://github.com/actions/download-artifact) from 4 to 5.

Release notes
*Sourced from actions/download-artifact's releases <https://github.com/actions/download-artifact/releases>.*
<blockquote>
<h2>v5.0.0</h2>
<h2>What's Changed</h2>

- Update README.md by `@​nebuk89` <https://github.com/nebuk89> in actions/download-artifact#407 <https://redirect.github.com/actions/download-artifact/pull/407>
- BREAKING fix: inconsistent path behavior for single artifact downloads by ID by `@​GrantBirki` <https://github.com/GrantBirki> in actions/download-artifact#416 <https://redirect.github.com/actions/download-artifact/pull/416>

<h2>v5.0.0</h2>
<h3>🚨 Breaking Change</h3>
This release fixes an inconsistency in path behavior for single artifact downloads by ID. **If you're downloading single artifacts by ID, the output path may change.**
<h4>What Changed</h4>
Previously, **single artifact downloads** behaved differently depending on how you specified the artifact:

- **By name**: `name: my-artifact` → extracted to `path/` (direct)
- **By ID**: `artifact-ids: 12345` → extracted to `path/my-artifact/` (nested)

Now both methods are consistent:

- **By name**: `name: my-artifact` → extracted to `path/` (unchanged)
- **By ID**: `artifact-ids: 12345` → extracted to `path/` (fixed - now direct)

<h4>Migration Guide</h4>
<h5>✅ No Action Needed If:</h5>

- You download artifacts by **name**
- You download **multiple** artifacts by ID
- You already use `merge-multiple: true` as a workaround

<h5>⚠️ Action Required If:</h5>
You download **single artifacts by ID** and your workflows expect the nested directory structure.
**Before v5 (nested structure):**
<pre lang="yaml">`- uses: actions/download-artifact@v4
  with:
    artifact-ids: 12345
    path: dist
# Files were in: dist/my-artifact/
`</pre>
<blockquote>
Where `my-artifact` is the name of the artifact you previously uploaded
</blockquote>
**To maintain old behavior (if needed):**
<pre lang="yaml">`&lt;/tr&gt;&lt;/table&gt;
`</pre>
</blockquote>
... (truncated)

Commits

- `634f93c` <https://github.com/actions/download-artifact/commit/634f93cb2916e3fdff6788551b99b062d0335ce0> Merge pull request #416 <https://redirect.github.com/actions/download-artifact/issues/416> from actions/single-artifact-id-download-path
- `b19ff43` <https://github.com/actions/download-artifact/commit/b19ff4302770b82aa4694b63703b547756dacce6> refactor: resolve download path correctly in artifact download tests (mainly ...
- `e262cbe` <https://github.com/actions/download-artifact/commit/e262cbee4ab8c473c61c59a81ad8e9dc760e90db> bundle dist
- `bff23f9` <https://github.com/actions/download-artifact/commit/bff23f9308ceb2f06d673043ea6311519be6a87b> update docs
- `fff8c14` <https://github.com/actions/download-artifact/commit/fff8c148a8fdd56aa81fcb019f0b5f6c65700c4d> fix download path logic when downloading a single artifact by id
- `448e3f8` <https://github.com/actions/download-artifact/commit/448e3f862ab3ef47aa50ff917776823c9946035b> Merge pull request #407 <https://redirect.github.com/actions/download-artifact/issues/407> from actions/nebuk89-patch-1
- `47225c4` <https://github.com/actions/download-artifact/commit/47225c44b359a5155efdbbbc352041b3e249fb1b> Update README.md
- See full diff in compare view <https://github.com/actions/download-artifact/compare/v4...v5>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=actions/download-artifact&package-manager=github_actions&previous-version=4&new-version=5)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

Dependabot will resolve any conflicts with this PR as long as you don't alter it yourself. You can also trigger a rebase manually by commenting `@dependabot rebase`.

[//]: # (dependabot-automerge-start)
[//]: # (dependabot-automerge-end)

---

Dependabot commands and options
You can trigger Dependabot actions by commenting on this PR:
- `@dependabot rebase` will rebase this PR
- `@dependabot recreate` will recreate this PR, overwriting any edits that have been made to it
- `@dependabot merge` will merge this PR after your CI passes on it
- `@dependabot squash and merge` will squash and merge this PR after your CI passes on it
- `@dependabot cancel merge` will cancel a previously requested merge and block automerging
- `@dependabot reopen` will reopen this PR if it is closed
- `@dependabot close` will close this PR and stop Dependabot recreating it. You can achieve the same result by closing it manually
- `@dependabot show <dependency name> ignore conditions` will show all of the ignore conditions of the specified dependency
- `@dependabot ignore this major version` will close this PR and stop Dependabot creating any more for this major version (unless you reopen the PR or upgrade to it yourself)
- `@dependabot ignore this minor version` will close this PR and stop Dependabot creating any more for this minor version (unless you reopen the PR or upgrade to it yourself)
- `@dependabot ignore this dependency` will close this PR and stop Dependabot creating any more for this dependency (unless you reopen the PR or upgrade to it yourself)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/432841
base-commit: 55da0d5eba01af7d7923be007fdb578451f500eb
