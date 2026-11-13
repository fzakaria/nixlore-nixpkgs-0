From: "mtul0729" <mtul0729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siyuan: 3.8.2 -> 3.8.12
Date: Fri, 13 Nov 2026 18:55:15 +0000
Message-ID: <576868.c6862110046@nixpkgs.nixlore.dev>
In-Reply-To: <576868@nixpkgs.nixlore.dev>
References: <576868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576868#issuecomment-6862110046
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the failure from the previous run. Since 3.8.10, upstream's `build:electron` deletes and
recreates `app/electron-dist` for the app's own compiled code, so the Electron runtime that
`postConfigure` copied there was gone by the time electron-builder looked for it
(`ENOENT: no such file or directory, rename 'linux-unpacked/electron' -> 'linux-unpacked/siyuan'`).
`1276a50` keeps the runtime in `electron-runtime` and points `-c.electronDist` at it — the same
fix the fork's `pkg/siyuan` branch has carried since 3.8.10-alpha.3.

Re-ran `nixpkgs-review` with the two Linux legs only:
https://github.com/mtul0729/nixpkgs-review-gha/actions/runs/43484933595 — `x86_64-linux` and
`aarch64-linux` both build, and the results are recorded in the comment above. Darwin still
cannot be covered: the macOS jobs sit in the runner queue for 15 minutes and are cancelled, so
that box stays unticked.

Prepared with Codex CLI 0.169.0; reviewed before posting.
