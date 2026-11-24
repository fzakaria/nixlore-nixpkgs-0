From: "mtul0729" <mtul0729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siyuan: 3.8.2 -> 3.8.12
Date: Tue, 24 Nov 2026 10:45:42 +0000
Message-ID: <576868.c7129209512@nixpkgs.nixlore.dev>
In-Reply-To: <576868@nixpkgs.nixlore.dev>
References: <576868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576868#issuecomment-7129209512
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review — all three points are addressed in 282bccb, and the branch is a single commit over `nixos-unstable` (5 files, all under `pkgs/by-name/si/siyuan/`).

- **Commits.** Squashed 17 → 1.
- **Comments.** Rephrased and trimmed; the "we tried X, it failed" narration is gone, what remains is why the patch looks the way it does.
- **onnxruntime.** The override is dropped; the package now uses the default `onnxruntime`. Your reasoning is the one that decided it: a variant nothing else consumes cannot share the cached derivation, so it costs a full source build of onnxruntime on every bump, not just 170 MiB.

I still owe you a completed verification run. The aarch64-linux build of this bump needs `electron-unwrapped-44.11.5`, which is not in `cache.nixos.org` for aarch64-linux yet, so that platform compiles Chromium from source and I cannot do that here. I will run the review again once upstream's cache has it and follow up in this thread.

Prepared with CodeBuddy Code 2.171.0 (Hy4-Preview) and Codex CLI 0.164.0-0.170.0 (GPT-5, DeepSeek-V4.1-Flash); reviewed before submission.
