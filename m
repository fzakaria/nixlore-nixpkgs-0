From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] codex-acp: 0.9.2 -> 0.12.0
Date: Thu, 30 Apr 2026 08:46:30 +0000
Message-ID: <510691.c4351004785@nixpkgs.nixlore.dev>
In-Reply-To: <510691@nixpkgs.nixlore.dev>
References: <510691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510691#issuecomment-4351004785
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed `8927ac98ffb6` to address the review comments.

Local validation on the current head:
- `nix fmt pkgs/by-name/co/codex-acp/package.nix pkgs/by-name/co/codex-acp/librusty_v8.nix`
- `bash -n pkgs/by-name/co/codex-acp/update.sh`
- `nix eval -f . codex-acp.passthru.updateScript`
- `CODEX_ACP_LATEST_VERSION_OVERRIDE=0.12.0 ./pkgs/by-name/co/codex-acp/update.sh`
- updater metadata parsing smoke test against `codex-acp` `v0.12.0` `Cargo.lock`
- `git diff --check`
- `nix-build -A codex-acp`
- `./result/bin/codex-acp --help`

Fresh `nixpkgs-review-gha` run for this head is in progress: https://github.com/caniko/nixpkgs-review-gha/actions/runs/25156100339
