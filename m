From: "kakooch" <kakooch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whisper-cli: init at 0.211.0
Date: Mon, 31 Aug 2026 04:45:00 +0000
Message-ID: <537432.c5473838760@nixpkgs.nixlore.dev>
In-Reply-To: <537432@nixpkgs.nixlore.dev>
References: <537432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537432#issuecomment-5473838760
X-GitHub-Login: kakooch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refreshed to the current upstream release and squashed back to a single `whisper-cli: init at 0.210.1` commit on the original base, so the PR is one clean init commit again.

- `version` 0.132.0 -> 0.210.1
- `src.hash` `sha256-W4w8uWkAP91X/XksrLkZImlXRn5/tlegd0U1SZN4ldc=`
- `vendorHash` `sha256-igwMhV0vG+B6BzMWaJS1EkmigJZpKXDpi1Y06wENHn0=` (recomputed: go.mod/go.sum moved between the two releases)

Rebuilt from scratch on aarch64-linux: `nix build` succeeds and `versionCheckHook` passes in `installCheckPhase`, with `./result/bin/whisper --version` printing `whisper version 0.210.1`. `nixfmt --check` is clean. The `Assisted-by:` trailer is carried on the new commit per the automation/AI policy.

Nothing else changed: same `finalAttrs` shape, same `changelog` line from the earlier review, `mainProgram = "whisper"`, and `passthru.updateScript = nix-update-script { }` for future bumps. Happy to rebase or adjust anything a reviewer would rather see done differently.
