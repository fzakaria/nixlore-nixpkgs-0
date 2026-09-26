From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] depot-tools: init at unstable-2026-04-29
Date: Sat, 26 Sep 2026 09:25:22 +0000
Message-ID: <515028.c5845006655@nixpkgs.nixlore.dev>
In-Reply-To: <515028@nixpkgs.nixlore.dev>
References: <515028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515028#issuecomment-5845006655
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Withdrawing pending a functional redesign.

The pinned upstream `cipd` script defaults `CIPD_ROOT` to `DEPOT_TOOLS_DIR`, which this wrapper points inside the read-only store (`$out/share/depot_tools`); the script then installs `.cipd_client` under that root (temp file via `mktemp -p "${CIPD_ROOT}"`, then `mv` into place). The PR neither packages a CIPD client nor redirects the root to a writable location, so what was validated is that the scripts parse and print — not that a real Chromium checkout workflow (`gclient sync` / `runhooks`) can run from the Nix store.

Reopen after a writable CIPD root (state dir) or a packaged client, plus an actual checkout smoke test.

Withdrawal comment drafted with AI assistance (OpenCode / MiMo).
