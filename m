From: "rhousand" <rhousand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-ego: init at 0.2.4
Date: Fri, 16 Oct 2026 14:47:43 +0000
Message-ID: <434623.c6218057895@nixpkgs.nixlore.dev>
In-Reply-To: <434623@nixpkgs.nixlore.dev>
References: <434623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434623#issuecomment-6218057895
X-GitHub-Login: rhousand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 434623`
Commit: [`e5542e4530fe1d97764126e1f96e2e2ead4595f9`](https://github.com/NixOS/nixpkgs/commit/e5542e4530fe1d97764126e1f96e2e2ead4595f9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e5542e4530fe1d97764126e1f96e2e2ead4595f9..pull/434623/head))
Merge: [`fca86adccf83bd1bd81a4bc947cc1a11562ba26c`](https://github.com/NixOS/nixpkgs/commit/fca86adccf83bd1bd81a4bc947cc1a11562ba26c)

Logs: https://github.com/rhousand/nixpkgs-review-gha/actions/runs/38908165677/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- git-ego

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- git-ego

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- git-ego

---

Built on all three platforms above, aarch64-darwin with `sandbox = true`. Ran the binary;
`git-ego --version` reports 0.2.4.

Checked and correct as written:

- `mainProgram = "git-ego"` matches the only installed binary
- `license = mit` matches upstream, and `CHANGELOG.md` exists at `v0.2.4` so the
  `meta.changelog` link resolves
- v0.2.4 is still the current upstream release, so this lands at the latest version
- `versionCheckKeepEnvironment = [ "HOME" ]` is load-bearing. Removing it fails the
  install check with `panic: could not get user home directory: $HOME is not defined` from
  `config/config.go:88`, so please keep it.

One question:

**Is `checkFlags = [ "--skip=TestIntegration_FullWorkflow" ]` still needed?** I removed it
and rebuilt sandboxed on both aarch64-darwin and x86_64-linux, and the test runs and passes
on both:
```
=== RUN   TestIntegration_FullWorkflow
--- PASS: TestIntegration_FullWorkflow (0.34s)
```
62 tests run with no skips and no failures. The test already guards itself with
`testing.Short()` and creates its own temporary HOME, and `gitMinimal` is in
`nativeCheckInputs`, so the sandbox seems to give it everything it needs.

If it was flaky or failing when you wrote the PR, something upstream may have fixed it
since. If it is still needed for a platform I did not build, a short comment above the line
saying why would stop a future reader deleting it, the way the `HOME` line above could
easily be deleted by someone who had not tested it.

Nothing else from me. Thanks for keeping this current over a long wait.

> [!NOTE]
> **AI-assisted review.** Drafted with Claude Code (Claude Opus 5), then manually
> reviewed and verified before posting.
