From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stirling-pdf: 2.14.3 -> 3.1.0
Date: Sat, 03 Oct 2026 08:57:10 +0000
Message-ID: <568090.c5967410766@nixpkgs.nixlore.dev>
In-Reply-To: <568090@nixpkgs.nixlore.dev>
References: <568090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568090#issuecomment-5967410766
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@staticdev I updated this PR to 3.0.2 and ran the cross-architecture review you suggested on the current head (`fe0bdfc`). The missing JPDFium ARM native that broke the earlier review is now in the Gradle lock.

- [Hosted `nixpkgs-review-gha` run](https://github.com/IanHollow/nixpkgs-review-gha/actions/runs/37106155046): `stirling-pdf`, `stirling-pdf-free`, and `stirling-pdf-desktop` all built on x86_64-linux and aarch64-linux, with no failed packages in either report.
- [Hosted aarch64-darwin run with sandboxing disabled](https://github.com/IanHollow/nixpkgs-review-gha/actions/runs/37107810185): all three packages built, with no failed packages in the report.
- Local aarch64-darwin: I invoked `nix shell nixpkgs#nixpkgs-review -c nixpkgs-review pr 568090 --systems aarch64-darwin --extra-nixpkgs-config '{ allowUnfree = true; }' --no-shell --print-result` with `sandbox = true`. The review reported all three packages built. I also smoke tested the free server's status endpoint and native and image PDF redaction on the exact PR merge commit.
- [NixOS VM test](https://github.com/IanHollow/nixpkgs-review-gha/actions/runs/37109471910): passed on x86_64-linux, including native and image redaction.

The earlier bot :x: is from the hosted Darwin `sandbox = relaxed` run: its Gradle build could not resolve the locked `foojay-resolver-convention` plugin. A [hosted `sandbox = true` comparison](https://github.com/IanHollow/nixpkgs-review-gha/actions/runs/37109711889) stopped at the same lookup. The package has `__darwinAllowLocalNetworking = true`; the same derivations built in the local sandbox and in the hosted unsandboxed run. The PR description records this runner difference and the remaining desktop GUI test gap.

Could you take another look at the updated PR? This comment was drafted with Codex (GPT-6).
