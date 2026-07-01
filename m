From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stylelint-lsp: remove pnpm_9's knownVulnerabilities, refactor
Date: Wed, 01 Jul 2026 17:26:58 +0000
Message-ID: <536260.c4858335120@nixpkgs.nixlore.dev>
In-Reply-To: <536260@nixpkgs.nixlore.dev>
References: <536260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536260#issuecomment-4858335120
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > what's the worst that could happen? someone runs it on a malicious css file and it crashes?
>
> [GHSA-w7jw-789q-3m8p](https://github.com/advisories/GHSA-w7jw-789q-3m8p) and [GHSA-4x5r-pxfx-6jf8](https://github.com/advisories/GHSA-4x5r-pxfx-6jf8) sound like they could cause more than a crash, but of course I don't know if stylelint-lsp is affected.

The first CVE is about `shell-quote`, looking at `pnpm-lock.json` it's required by `npm-run-all` which is a dev dependency, it may be only a problem at build time. From the name I'm assuming it's for running scripts in `package.json` which don't have weird shell quotation stuff.
The second one is about `babel` and source maps, I assume it's only relevant for web apps if the server is shipping source maps, for a language server it shouldn't matter, and it's a Low 3.2 CVSS.

With a short manual review I believe those 2 CVEs are not relevant, but this is what Claude Sonnet 4.6 has to say:

Claude's security assesment
```
❯ This is the stylelint-lsp repository. Check for security vulnerabilities with `pnpm audit` and assess whether it could impact end users. Take a deeper look at  CVE-2026-49356 and CVE-2026-9277.                                                                                                                                                                                                                                                                                       

● I'll run the audit and explore the repo structure in parallel.

  Read 1 file, ran 2 shell commands 

● Let me get the full audit output in JSON format to find the specific CVEs requested.

  Searched for 1 pattern, ran 4 shell commands 

● Now let me search for those specific CVEs in the audit data and check which paths are dev-only.

  Ran 1 shell command 

● Now let me check the exact dependency chain for the two target CVEs and which are production vs dev-only.

  Ran 4 shell commands 

● Now I have a complete picture. Note that pnpm incorrectly reports dev=False for all paths — I need to manually classify based on which root package starts each path.

  Ran 1 shell command 

● Here is the full assessment.

  ---
  Security Audit — stylelint-lsp

  Summary: 29 advisories total

  Critical: 1 | High: 10 | Moderate: 11 | Low: 7

  Pnpm incorrectly marks everything dev=False — I manually traced paths against the package.json dependency lists.

  ---
  End-user impact: minimal (3 production-chain issues)

  Only packages rooted at stylelint (a prod dep) are shipped to end users. All others live exclusively in devDependencies (eslint, jest, rimraf, npm-run-all, lint-staged, etc.) and are NOT included in the published package (only dist/ is shipped per the files field).

  ┌──────────┬─────────┬────────────────┬──────────────────────────────┬───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────┐
  │ Severity │ Package │      CVE       │             Path             │                                                                  Risk in context                                                                  │
  ├──────────┼─────────┼────────────────┼──────────────────────────────┼───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────┤
  │ Moderate │ postcss │ CVE-2026-41305 │ stylelint > postcss          │ XSS via unescaped </style> in CSS stringify output — irrelevant since stylelint-lsp never renders HTML                                            │
  ├──────────┼─────────┼────────────────┼──────────────────────────────┼───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────┤
  │ Moderate │ ajv     │ CVE-2025-69873 │ stylelint > table > ajv      │ ReDoS via $data option in stylelint's internal schema validation — would require a crafted .stylelintrc; only affects the developer's own machine │
  ├──────────┼─────────┼────────────────┼──────────────────────────────┼───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────┤
  │ Moderate │ nanoid  │ CVE-2024-55565 │ stylelint > postcss > nanoid │ Predictable output with non-integer input — postcss uses nanoid for internal IDs; not exploitable via LSP                                         │
  └──────────┴─────────┴────────────────┴──────────────────────────────┴───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────┘

  Net assessment for end users: low severity. None of the production-chain vulnerabilities are plausibly exploitable through normal LSP usage. The postcss XSS requires HTML rendering that never happens; the ajv ReDoS requires a malicious config file; the nanoid issue has no meaningful attack surface here.

  ---
  CVE-2026-9277 (Critical) — shell-quote

  .> npm-run-all > shell-quote

  npm-run-all is a devDependency. This never ships to end users.

  The vulnerability: shell-quote's quote() function uses /(.)/g for backslash escaping, which in JavaScript does not match line terminators (\n, \r, U+2028, U+2029). A .op field containing a newline therefore escapes the shell quoting context and allows command injection.

  Impact in this project: npm-run-all uses shell-quote to build shell command strings when running run-s/run-p scripts (used in the prepare script). Exploitation would require an attacker to control .op values fed to quote() — practically, this means they'd already need to have modified package.json. No end-user exposure.

  Fix: upgrade npm-run-all to a version that pulls shell-quote >= 1.8.4, or add an override in package.json:
  "pnpm": {
    "overrides": {
      "shell-quote": ">=1.8.4"
    }
  }

  ---
  CVE-2026-49356 (Low) — @babel/core

  .> jest > @jest/core > @jest/reporters > istanbul-lib-instrument > @babel/core

  jest is a devDependency. This never ships to end users.

  The vulnerability: @babel/core <= 7.29.0 will follow a sourceMappingURL comment in source code and read the referenced source map file from disk. All three conditions must hold simultaneously: attacker controls the input source code, can read the babel output, and knows a target source map path.

  Impact in this project: babel runs during jest coverage collection (istanbul). To exploit this, someone would need to embed a malicious sourceMappingURL into a test file in the repo. This is a supply-chain or insider threat, not an end-user concern. Severity is rated low by the advisory itself.

  Fix: override @babel/core to >= 7.29.6:
  "pnpm": {
    "overrides": {
      "@babel/core": ">=7.29.6"
    }
  }

  ---
  Recommended actions (priority order)

  1. Update stylelint to get a patched postcss and ajv — these are the only prod-chain issues.
  2. Add pnpm overrides for shell-quote >= 1.8.4 and @babel/core >= 7.29.6 to silence the high/critical dev-only findings.
  3. Consider replacing npm-run-all — it's effectively unmaintained; npm-run-all2 is the maintained fork.
  4. The remaining high/moderate issues (minimatch, flatted, cross-spawn, js-yaml, braces, glob, etc.) are all dev-toolchain only and pose no end-user risk.
```
TLDR: most of the vulnerabilities are in dev dependencies, and the rest are hardly exploitable with normal LSP usage, overall this has very low risk. The worst that could happen is the language server hangs with a maliciously crafted `.stylellintrc` file.
