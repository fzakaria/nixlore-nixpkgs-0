From: "rschaffar" <rschaffar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogcli: 0.44.0 -> 0.47.0
Date: Sat, 24 Oct 2026 10:55:20 +0000
Message-ID: <578216.r5637990791@nixpkgs.nixlore.dev>
In-Reply-To: <578216@nixpkgs.nixlore.dev>
References: <578216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578216#pullrequestreview-5637990791
X-GitHub-Login: rschaffar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Reviewed gogcli 0.44.0 → 0.47.0 and upstream changes across all three releases. The Nixpkgs change updates only the version, source hash, and vendor hash; it retains the Go 1.27 builder, linker metadata, and version test.

**Upstream:** [full diff](https://github.com/openclaw/gogcli/compare/cf42bb7c9f67d3369090de95a7b84ee258be9b02...f7dab31f4249cb4f275dff81e2f840d6c626bf39) · [0.45–0.47 changelogs](https://github.com/openclaw/gogcli/blob/f7dab31f4249cb4f275dff81e2f840d6c626bf39/CHANGELOG.md#L3-L45).

**Tested PR head `27cad85f7d5942edc1348dcc32ec37859fe16678` on x86_64-linux (Nix 2.34.9):**

- Built `gogcli` from source with sandboxing enabled and passed `gogcli.tests.version`.
- Checked version/tag/date metadata, help, no-arguments status, explicit JSON status, environment-selected JSON status, and structured JSON error/exit-code behavior using an isolated, credential-free home.
- Ran `nixpkgs-review` 4.0.0 against the PR merged into its target base: one affected package, `gogcli`, passed using the previously built output.
- Tested bounded live Gmail search, Calendar events, and Drive listing requests. All succeeded with valid JSON, using `--readonly`, `--no-input`, `--gmail-no-send`, exact command allowlists, and `--wrap-untrusted`. No writes were attempted.

Assisted by pi (openai-codex/gpt-6.1-sol).

Reviewed-by: rschaffar <rschaffar@users.noreply.github.com>
