From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: split desktop app into t3code-desktop and t3code-cli
Date: Sat, 24 Oct 2026 02:28:16 +0000
Message-ID: <555814.c6378753405@nixpkgs.nixlore.dev>
In-Reply-To: <555814@nixpkgs.nixlore.dev>
References: <555814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555814#issuecomment-6378753405
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased onto current `master` and pushed `22be3786e226`, retaining the existing 0.1.0 version and dependency hashes.

Also corrected the remaining server-only build issue: `enableDesktop = false` previously skipped installing desktop artifacts but still ran `build:desktop`. The CLI now runs `pnpm exec vp run --filter t3 build`, which builds the server and its web UI dependency. The desktop variant still runs `build:desktop`.

Verified on this revision:
- All applicable CI checks pass; merge conflicts are resolved.
- Complete CLI derivation graphs on x86_64-linux and aarch64-linux contain no Electron derivations.
- A fresh x86_64-linux server build passed. An isolated `t3 serve --mode web` returned HTTP 200 with the web UI; its output has no desktop executable and its runtime closure contains no Electron.

The shared pnpm dependency fetch is unchanged and still includes desktop npm dependencies. No fresh ARM build or desktop runtime test is claimed for this revision.

Assisted by Codex (OpenAI GPT-6.1-sol).
