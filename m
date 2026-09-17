From: "tlvince" <tlvince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepseek-harness: init at 0.1.6-alpha.1
Date: Thu, 17 Sep 2026 09:09:24 +0000
Message-ID: <554081.c5711865781@nixpkgs.nixlore.dev>
In-Reply-To: <554081@nixpkgs.nixlore.dev>
References: <554081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554081#issuecomment-5711865781
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still get hash mismatches with a2ffb4f45d5fdeb76d743b5cbbb295f34245d7a3 on both [x86_64](https://github.com/tlvince/nixos-config/actions/runs/35201492232/job/105137048658?pr=529#step:8:4155) and aarch64-linux:
```
error: hash mismatch in fixed-output derivation '/nix/store/8f413cy5yim2iia9s9mzhxiwg0dp69xw-deepseek-harness-pnpm-deps.drv':
         specified: sha256-FkexXPBmafoOqkrs9L4YPLGyP+A97CdYQMXvRZtWwWk=
            got:    sha256-DNGGgnec3hFUs3LDorlUGzzgRT88i33y8TqyXfoXVnY=
```
I've had a look and you're correct that the hash branching is unnecessary; the pnpm fetcher [installs with `--force`](https://github.com/NixOS/nixpkgs/blob/6285de71f95376a62cdf991b8eaea34ef93eaf78/pkgs/build-support/node/fetch-pnpm-deps/default.nix#L144), so opt-depends for all architectures are fetched.

Side note
I found it surprising dsh pulls in Claude Code and Codex, which [subagents can use to shell out to](https://github.com/deepseek-ai/deepseek-harness/tree/0d1f50007f9bca3f52b06e1c3074fa14d5fb0720/packages/subagent), although these plugins are disabled by default.

Because of `--force`, this adds ~3.5GB unpacked to the store via:
```
@anthropic-ai/claude-agent-sdk
@anthropic-ai/claude-agent-sdk-darwin-arm64
@anthropic-ai/claude-agent-sdk-darwin-x64
@anthropic-ai/claude-agent-sdk-linux-arm64
@anthropic-ai/claude-agent-sdk-linux-arm64-musl
@anthropic-ai/claude-agent-sdk-linux-x64
@anthropic-ai/claude-agent-sdk-linux-x64-musl
@anthropic-ai/claude-agent-sdk-win32-arm64
@anthropic-ai/claude-agent-sdk-win32-x64
@anthropic-ai/sdk
@openai/codex
@openai/codex-darwin-arm64
@openai/codex-darwin-x64
@openai/codex-linux-arm64
@openai/codex-linux-x64
@openai/codex-win32-arm64
@openai/codex-win32-x64
```
Since they're opt-depends (and runtime disabled), they could in-theory be dropped (and I'm unsure they'll even run on NixOS without patching), but it's a hack (a LLM came up with this):
```
prePnpmInstall = ''
  # Drop the Codex/Claude-Code platform binaries from the fetch closure...
  yq -yi '
    (.packages, .snapshots) |= with_entries(
      select(
        (.key | startswith("@anthropic-ai/claude-agent-sdk-")
          or test("^@openai/codex@.+-(darwin|linux|win32)"))
        | not
      )
    )
    | .snapshots |= with_entries(
      if ((.key | startswith("@anthropic-ai/claude-agent-sdk@"))
          or (.key | test("^@openai/codex@[^-]+$")))
         and (.value | has("optionalDependencies")) then
        .value.optionalDependencies |= with_entries(
          select(
            (.key | startswith("@anthropic-ai/claude-agent-sdk-")
              or startswith("@openai/codex-"))
            | not
          )
        )
      else . end
    )
  ' pnpm-lock.yaml
'';
```
Not sure why we're getting different hashes.
