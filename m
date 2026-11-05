From: "rschaffar" <rschaffar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogcli: 0.47.0 -> 0.47.1
Date: Thu, 05 Nov 2026 13:57:59 +0000
Message-ID: <583486.r5786057769@nixpkgs.nixlore.dev>
In-Reply-To: <583486@nixpkgs.nixlore.dev>
References: <583486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583486#pullrequestreview-5786057769
X-GitHub-Login: rschaffar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Reviewed gogcli 0.47.0 → 0.47.1 and the upstream changes. The Nixpkgs change updates only the version, source hash, and vendor hash; it retains the Go 1.27 builder, linker metadata, and version test.

**Upstream:** [full diff](https://github.com/openclaw/gogcli/compare/f7dab31f4249cb4f275dff81e2f840d6c626bf39...cbb7f01f76fa8a815aec4b21b64395d87e454bbb) · [0.47.1 changelog](https://github.com/openclaw/gogcli/blob/cbb7f01f76fa8a815aec4b21b64395d87e454bbb/CHANGELOG.md#L3-L15).

**Tested PR head `2d943e0fbba744074d069188b42bc10cab5f3057` on x86_64-linux (Nix 2.34.9):**

- Built `gogcli` from source with sandboxing enabled and passed `gogcli.tests.version`.
- Checked version/tag/date metadata, help, no-arguments status, explicit JSON status, environment-selected JSON status, and structured JSON error/exit-code behavior using an isolated, credential-free home.
- Ran `nixpkgs-review` 4.0.0 against the PR merged into its target base: one affected package, `gogcli`, passed using the previously built output.
- Tested bounded live Gmail search, Calendar events, and Drive listing requests. All succeeded with valid JSON, using `--readonly`, `--no-input`, `--gmail-no-send`, exact command allowlists, and `--wrap-untrusted`. No writes were attempted.

Assisted by Brabbler (openai-codex/gpt-6.1-sol).

Reviewed-by: rschaffar <rschaffar@users.noreply.github.com>
