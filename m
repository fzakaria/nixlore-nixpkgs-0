From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] .github: Bump actions/github-script from 8.0.0 to 9.0.0
Date: Fri, 10 Apr 2026 11:23:11 +0000
Message-ID: <508580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508580
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [actions/github-script](https://github.com/actions/github-script) from 8.0.0 to 9.0.0.

Release notes
*Sourced from actions/github-script's releases <https://github.com/actions/github-script/releases>.*
<blockquote>
<h2>v9.0.0</h2>
**New features:**

- **`getOctokit` factory function** — Available directly in the script context. Create additional authenticated Octokit clients with different tokens for multi-token workflows, GitHub App tokens, and cross-org access. See Creating additional clients with `getOctokit` <https://github.com/actions/github-script#creating-additional-clients-with-getoctokit> for details and examples.
- **Orchestration ID in user-agent** — The `ACTIONS_ORCHESTRATION_ID` environment variable is automatically appended to the user-agent string for request tracing.

**Breaking changes:**

- **`require('@actions/github')` no longer works in scripts.** The upgrade to `@actions/github` v9 (ESM-only) means `require('@actions/github')` will fail at runtime. If you previously used patterns like `const { getOctokit } = require('@actions/github')` to create secondary clients, use the new injected `getOctokit` function instead — it's available directly in the script context with no imports needed.
- `getOctokit` is now an injected function parameter. Scripts that declare `const getOctokit = ...` or `let getOctokit = ...` will get a `SyntaxError` because JavaScript does not allow `const`/`let` redeclaration of function parameters. Use the injected `getOctokit` directly, or use `var getOctokit = ...` if you need to redeclare it.
- If your script accesses other `@actions/github` internals beyond the standard `github`/`octokit` client, you may need to update those references for v9 compatibility.

<h2>What's Changed</h2>

- Add ACTIONS_ORCHESTRATION_ID to user-agent string by `@​Copilot` <https://github.com/Copilot> in actions/github-script#695 <https://redirect.github.com/actions/github-script/pull/695>
- ci: use deployment: false for integration test environments by `@​salmanmkc` <https://github.com/salmanmkc> in actions/github-script#712 <https://redirect.github.com/actions/github-script/pull/712>
- feat!: add getOctokit to script context, upgrade `@​actions/github` v9, `@​octokit/core` v7, and related packages by `@​salmanmkc` <https://github.com/salmanmkc> in actions/github-script#700 <https://redirect.github.com/actions/github-script/pull/700>

<h2>New Contributors</h2>

- `@​Copilot` <https://github.com/Copilot> made their first contribution in actions/github-script#695 <https://redirect.github.com/actions/github-script/pull/695>

**Full Changelog**: https://github.com/actions/github-script/compare/v8.0.0...v9.0.0 <https://github.com/actions/github-script/compare/v8.0.0...v9.0.0>
</blockquote>

Commits

- `3a2844b` <https://github.com/actions/github-script/commit/3a2844b7e9c422d3c10d287c895573f7108da1b3> Merge pull request #700 <https://redirect.github.com/actions/github-script/issues/700> from actions/salmanmkc/expose-getoctokit + prepare re...
- `ca10bbd` <https://github.com/actions/github-script/commit/ca10bbdd1a7739de09e99a200c7a59f5d73a4079> fix: use `@​octokit/core/`types import for v7 compatibility
- `86e48e2` <https://github.com/actions/github-script/commit/86e48e20ac85c970ed1f96e718fd068173948b7b> merge: incorporate main branch changes
- `c108472` <https://github.com/actions/github-script/commit/c1084728b5b935ec4ddc1e4cee877b01797b3ff9> chore: rebuild dist for v9 upgrade and getOctokit factory
- `afff112` <https://github.com/actions/github-script/commit/afff112e4f8b57c718168af75b89ce00bc8d091d> Merge pull request #712 <https://redirect.github.com/actions/github-script/issues/712> from actions/salmanmkc/deployment-false + fix user-ag...
- `ff8117e` <https://github.com/actions/github-script/commit/ff8117e5b78c415f814f39ad6998f424fee7b817> ci: fix user-agent test to handle orchestration ID
- `81c6b78` <https://github.com/actions/github-script/commit/81c6b7876079abe10ff715951c9fc7b3e1ab389d> ci: use deployment: false to suppress deployment noise from integration tests
- `3953caf` <https://github.com/actions/github-script/commit/3953caf8858d318f37b6cc53a9f5708859b5a7b7> docs: update README examples from `@​v8` <https://github.com/v8> to `@​v9` <https://github.com/v9>, add getOctokit docs and v9 brea...
- `c17d55b` <https://github.com/actions/github-script/commit/c17d55b90dcdb3d554d0027a6c180a7adc2daf78> ci: add getOctokit integration test job
- `a047196` <https://github.com/actions/github-script/commit/a047196d9a02fe92098771cafbb98c2f1814e408> test: add getOctokit integration tests via callAsyncFunction
- Additional commits viewable in compare view <https://github.com/actions/github-script/compare/ed597411d8f924073f98dfc5c65a23a2325f34cd...3a2844b7e9c422d3c10d287c895573f7108da1b3>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=actions/github-script&package-manager=github_actions&previous-version=8.0.0&new-version=9.0.0)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/508580
base-commit: 7a0597d154a4f90b29c0dcd8cb465de0986452a6
