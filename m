From: "agilesteel" <agilesteel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] herdr: install per-agent integration assets into share/herdr/integrations
Date: Sun, 27 Sep 2026 21:16:45 +0000
Message-ID: <567056.r5332134492@nixpkgs.nixlore.dev>
In-Reply-To: <567056@nixpkgs.nixlore.dev>
References: <567056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567056#pullrequestreview-5332134492
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built on x86_64-linux and verified the output tree: all 18 agent directories are present under `share/herdr/integrations`, no `*.test.ts` remain, and the tree is identical to the source assets minus the tests (and to the numtide/llm-agents.nix tree).

Also verified the declarative use case end to end: installed the claude integration into a throwaway HOME, replaced the written hook with a symlink to the store copy, and `herdr integration status` still reports `current`. The registered command is `bash '<path>' session`, so the read-only store mode is fine; upstream's chmod +x after install is not load-bearing.

One note for users, not for this PR: a few install-time filenames differ from the asset names (omp becomes `herdr-omp-agent-state.ts`, the opencode v2 plugin lands as `herdr-opencode/tui.js`, hermes installs as a directory named `herdr-agent-state`), so declarative setups need to map those themselves.

Reviewed-by: agilesteel <agilesteel@users.noreply.github.com>
