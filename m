From: "rschaffar" <rschaffar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogcli: 0.40.0 -> 0.43.0
Date: Fri, 02 Oct 2026 01:22:44 +0000
Message-ID: <568921.r5387389587@nixpkgs.nixlore.dev>
In-Reply-To: <568921@nixpkgs.nixlore.dev>
References: <568921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568921#pullrequestreview-5387389587
X-GitHub-Login: rschaffar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Reviewed the gogcli 0.40.0 → 0.43.0 package diff and upstream changes across all three releases. The Nixpkgs change updates only the version, source hash, and vendor hash; it retains the Go 1.27 builder, linker metadata, and version test.

Upstream: [full diff](https://github.com/openclaw/gogcli/compare/a3065f53c38f31ae1c7e0edfcb5923652ee08d03...3b5122f4c81c5df6df38ee48e01327f1034364ee) · changelogs for [0.41.0](https://github.com/openclaw/gogcli/blob/3b5122f4c81c5df6df38ee48e01327f1034364ee/CHANGELOG.md#0410---2026-09-22), [0.42.0](https://github.com/openclaw/gogcli/blob/3b5122f4c81c5df6df38ee48e01327f1034364ee/CHANGELOG.md#0420---2026-09-25), and [0.43.0](https://github.com/openclaw/gogcli/blob/3b5122f4c81c5df6df38ee48e01327f1034364ee/CHANGELOG.md#0430---2026-09-30). Notable additions include raw Gmail drafts and persisted batch operations; 0.43.0 changes no-arguments output to status and adds JSON error envelopes and page metadata.

Tested PR head c5c82734bdcfa567ae13d6ce9551bf5944f3214e on x86_64-linux (Nix 2.34.8):

- Built gogcli from source and passed gogcli.tests.version. Checked version/build metadata, help, no-arguments status, JSON status, and the JSON error/exit-code behavior with an isolated, credential-free home.
- Confirmed the rebuilt system’s flake lock and runtime closure point to this exact PR head and package output. The installed account-isolated wrapper reports v0.43.0 with the expected tag and deterministic build date.
- Through that wrapper, verified --readonly, --no-input, --gmail-no-send, untrusted-content wrapping, and an exact command allowlist. Bounded live Gmail search, Calendar events, and Drive listing requests each succeeded with valid JSON; no writes were attempted.

Assisted by pi (openai-codex/gpt-6-sol).

Reviewed-by: rschaffar <rschaffar@users.noreply.github.com>
