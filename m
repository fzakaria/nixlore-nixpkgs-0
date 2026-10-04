From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netgen-vlsi: 1.5.323 -> 1.5.324
Date: Sun, 04 Oct 2026 19:49:42 +0000
Message-ID: <570100.c5983754472@nixpkgs.nixlore.dev>
In-Reply-To: <570100@nixpkgs.nixlore.dev>
References: <570100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570100#issuecomment-5983754472
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The \`librelane\` build failure reported here is unrelated to this \`netgen-vlsi\` bump — \`netgen-vlsi\` itself built fine. It's a pre-existing breakage on master: \`librelane\` depends on \`openroad\`, and \`openroad\`'s \`dbSta\` test suite segfaults inside Boost.JSON's array allocator when built with the current default \`gcc16\` + \`boost\` 1.91 (a GCC 16 miscompilation of Boost.JSON 1.91's internal array code, triggered by \`dbSta::reportCellUsage()\`'s JSON report). Reproduced and bisected with a standalone test case:

| Boost | GCC | Result |
|---|---|---|
| 1.91 | 15 | pass |
| 1.91 | 16 | **segfault** |
| 1.92 | 16 | pass |

Fix is upstream in two PRs: #570254 (add Boost 1.92.0) and #570255 (bump default boost to 1.92). Once those land, this \`netgen-vlsi\` bump should be safe to merge as-is.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_015nagR3thVVbRLcqE9rSr6w
