From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {opencode,opencode-desktop}: 1.4.11 -> 1.14.19
Date: Mon, 20 Apr 2026 07:03:01 +0000
Message-ID: <511588.c4278515529@nixpkgs.nixlore.dev>
In-Reply-To: <511588@nixpkgs.nixlore.dev>
References: <511588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511588#issuecomment-4278515529
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@typedrat This PR seems very AI-generated to me, since there are a lot of false statements and unnecessary changes.

> Added `--filter ./` and `--filter ./packages/shared` to bun install to match updated workspace layout

No need to add `--filter ./` which includes the root package. Upstream uses `--filter !./` to exclude the root package.

> Schema generation consolidated: upstream merged `config.json` and `tui.json` into a single `schema.json`, so `passthru.jsonschema` is now a single path instead of an attrset

Docs say otherwise https://opencode.ai/docs/config/#tui. Code as well https://github.com/anomalyco/opencode/blob/7a568a457fd7f1e496e11dc377a0c3edfaa17107/packages/opencode/script/schema.ts.

> Channel set to `"latest"` (upstream dropped the `"stable"` channel label)

Channel can be whatever you want. Upstream uses https://github.com/anomalyco/opencode/blob/f3d5a71620d0ffe399490cdbb0bb113524debdf8/.github/workflows/publish.yml#L482

> Use `makeWrapper` instead of `makeBinaryWrapper`

See https://nixos.org/manual/nixpkgs/stable/#fun-makeWrapper

> Using the makeBinaryWrapper implementation is usually preferred, as it ...

We're happy to take contributions, but please review the code yourself before submitting a PR. All of these points didn't need a lot of investigation.
