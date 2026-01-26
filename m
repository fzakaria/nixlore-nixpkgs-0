From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codechecker: fix clang-tidy path resolution
Date: Mon, 26 Jan 2026 14:27:15 +0000
Message-ID: <484025.c3799882450@nixpkgs.nixlore.dev>
In-Reply-To: <484025@nixpkgs.nixlore.dev>
References: <484025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484025#issuecomment-3799882450
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need to clarify my previous assessment: the symlink resolution issue only occurs when `clang-tools` is installed separately from `codechecker`. This happens when:
- Building `codechecker` with `withClangTools = false`
- Then providing `clang-tidy` separately (e.g., in a dev shell with `clang-tools` installed)

When `clang-tools` added to PATH with `codechecker` via `withClangTools = true`, CodeChecker correctly detects and uses `clang-tidy` without issue. So, I'm closing this PR.
