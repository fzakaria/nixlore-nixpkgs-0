From: "sun617" <sun617@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] herdr: install per-agent integration assets into share/herdr/integrations
Date: Mon, 26 Oct 2026 05:40:27 +0000
Message-ID: <567056.c6409089752@nixpkgs.nixlore.dev>
In-Reply-To: <567056@nixpkgs.nixlore.dev>
References: <567056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567056#issuecomment-6409089752
X-GitHub-Login: sun617
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch on both counts — fixed.

- The commit now carries `Assisted-by: Pi (deepseek-v4.1-flash)`, and the summary has a disclosure section. Everything in the body is something I ran myself: built the patched derivation on x86_64-linux, checked `share/herdr/integrations` (18 agent dirs, no `*.test.ts` left), `diff -rq` against llm-agents' exported tree (identical), and confirmed `herdr integration status` reports `current` for a store-symlinked integration.
- Switched the summary to the current template, so the `Follows the automation/AI policy` line and the per-platform boxes are back.

Also rebased onto master while I was in here: the package moved 0.9.1 → 0.9.5 since I opened this, so I rebuilt and re-verified against 0.9.5. The asset list is unchanged (still 18 agents) and `src/integration/assets` still ships, and the `find -delete` still matters because `herdr-agent-state.test.ts` sits at the top of the assets dir.

Unrelated, in case the red `Test` check caught your eye: it is `action_required` — the run is waiting for a maintainer to approve it, and it has no jobs, so nothing about the diff is failing there.
