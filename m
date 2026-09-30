From: "rhousand" <rhousand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alphai-tui: init at 0.36.0
Date: Wed, 30 Sep 2026 16:33:05 +0000
Message-ID: <562488.r5369142144@nixpkgs.nixlore.dev>
In-Reply-To: <562488@nixpkgs.nixlore.dev>
References: <562488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562488#pullrequestreview-5369142144
X-GitHub-Login: rhousand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))

Command: `nixpkgs-review pr 562488`
Commit: [`75796c09f2527755f6bb7487eb0743bc408c3bf7`](https://github.com/NixOS/nixpkgs/commit/75796c09f2527755f6bb7487eb0743bc408c3bf7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/75796c09f2527755f6bb7487eb0743bc408c3bf7..pull/562488/head))
Merge: [`5ea377bfc44afb899a5c637ce3d642fa074cd6cb`](https://github.com/NixOS/nixpkgs/commit/5ea377bfc44afb899a5c637ce3d642fa074cd6cb)

Logs: https://github.com/rhousand/nixpkgs-review-gha/actions/runs/36711438621/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- alphai-tui

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- alphai-tui

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- alphai-tui

---

The CA certificate and localhost-binding fixes work. The full suite is green on every
platform I can build, `394 passed; 0 failed; 3 ignored` on x86_64-linux and on
aarch64-darwin under `sandbox = true`, matching the report above.

Re-checked at 0.27.0:

- `mainProgram = "alphai-tui"` matches the only installed binary
- `license = mit` matches upstream
- v0.27.0 is the current tag, so this lands at the latest release
- `CHANGELOG.md` exists at that tag and the `meta.changelog` link returns 200
- `versionCheckHook` passes

The comment above `__darwinAllowLocalNetworking` is a nice touch: it records why both that
and `SSL_CERT_FILE` are there, which is exactly the thing that gets deleted by a future
cleanup otherwise.

Nothing further from me. Thanks for working through the version bump, the description
split, and the sandbox failures.

> [!NOTE]
> **AI-assisted review.** Drafted with Claude Code (Claude Opus 5), then manually
> reviewed and verified before posting.

Reviewed-by: rhousand <rhousand@users.noreply.github.com>
