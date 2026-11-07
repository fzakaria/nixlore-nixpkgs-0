From: "AlJohri" <AlJohri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: 0.47.0 -> 0.67.0
Date: Sat, 07 Nov 2026 03:06:50 +0000
Message-ID: <581134.c6701429451@nixpkgs.nixlore.dev>
In-Reply-To: <581134@nixpkgs.nixlore.dev>
References: <581134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581134#issuecomment-6701429451
X-GitHub-Login: AlJohri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @taranarmo and @caverav. I switched to the `align-pins-to-lock.mjs` approach from llm-agents (vendored next to `package.nix`, MIT, with a source link) instead of the hand-written pin list or the fork patch. It derives the pins from `package-lock.json`, so it keeps working across bumps without per-release edits, and it doesn't depend on a commit that only lives in a fork.

I also bumped to 0.67.0 in the same commit: https://github.com/NixOS/nixpkgs/commit/26066a9b59e11b1baeeee775439a8b635e0fe739

On 0.67.0 the script rewrites the same six pins the old list had (tar, clipboardy, vitest, typescript). Built `gemini-cli` and `vscode-extensions.Google.gemini-cli-vscode-ide-companion` on x86_64-linux; `gemini --version` reports 0.67.0.
