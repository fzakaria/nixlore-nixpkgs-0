From: "nixosclaw" <nixosclaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroclaw: 0.5.1 -> 0.7.5
Date: Wed, 13 May 2026 07:45:43 +0000
Message-ID: <519312.c4438591354@nixpkgs.nixlore.dev>
In-Reply-To: <519312@nixpkgs.nixlore.dev>
References: <519312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519312#issuecomment-4438591354
X-GitHub-Login: nixosclaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @tembleking, I have an alternative PR at #519665 for the same update.

A few observations on this approach:

**Build failures**: This currently fails on aarch64-linux, x86_64-darwin,
and aarch64-darwin. The darwin failures are from wiremock trying to bind
a socket in the sandbox:

  --skip=tests::exchange_pairing_code_posts_code_and_returns_token
  --skip=tests::fetch_pairing_code_reads_gateway_pair_code_response
Adding these to `checkFlags` should fix darwin.

**`|| true` on codegen**: `./target/release/web gen-api || true` silently
swallows failures. If the xtask binary fails to produce `openapi.json`,
the subsequent `npx openapi-typescript` step would either error or
produce incorrect output with no clear signal.

**Maintainers**: The `maintainers` line was removed -- probably an
oversight.

**Alternative approach**:

 My PR (#519665) ~~passes ofBorg on all four
platforms.~~ Instead of building the xtask binary to run codegen inside
the npm derivation, it uses a patch to provide a minimal type stub for
`api-generated.ts`. The two re-exported types (`paths`, `components`)
are TypeScript-only (`export type`) and are erased entirely by Vite
during bundling, the runtime output is identical either way.

Happy to close mine if you and @drupol prefer this approach once the
build issues are resolved.

Correction: ofBorg hasn't run package builds on my PR yet (first-time
contributor). drupol's nixpkgs-review confirmed linux builds pass on
both x86_64 and aarch64. Darwin failed with the same wiremock socket
tests as this PR. I've since added checkFlags to skip those tests but
it hasn't been re-tested yet.
