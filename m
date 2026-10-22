From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.onnx-ir: 0.2.1 -> 1.1.0
Date: Thu, 22 Oct 2026 06:22:22 +0000
Message-ID: <577203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577203
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps `python3Packages.onnx-ir` from 0.2.1 to 1.1.0. Changelog: https://github.com/onnx/ir-py/releases/tag/v1.1.0

**Changes:**
- The safetensors 0.8.0 fix (onnx/ir-py#439) is part of 1.0.0, so the patch is dropped.
- `packaging` is now a declared runtime dependency (onnx/ir-py#480).

**Testing:** rebased onto master (9e05b47e), on x86_64-linux:
- onnx-ir: 1796 passed, 2 skipped.
- onnxscript: 186 passed, 3 skipped, 1 xfailed. onnxscript 0.7.2 allows `onnx_ir>=0.1.16,<2`, so it needs no bump.
- The other packages that depend on onnx-ir or onnxscript build, with their tests where enabled: onnx-asr, amd-quark, rsl-rl-lib (187 passed), torch-geometric, torchlensmaker (273 passed), immich-machine-learning (177 passed), and transformer-engine (with `cudaSupport`, `cudaCapabilities = [ "8.9" ]`).
- Earlier, before the rebase: onnx-ir and onnxscript built on aarch64-linux (tests are off there).

**AI disclosure:** this commit and this description were produced with Claude Code (Claude Opus 5.5), as the commit's `Assisted-by:` trailer says. I have reviewed it.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577203
base-commit: cecebc784c34f63292a3d041642040e1fa536a55
