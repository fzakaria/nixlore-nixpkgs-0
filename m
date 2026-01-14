From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cargo-semver-checks (aarch64-linux)
Date: Wed, 14 Jan 2026 14:27:06 +0000
Message-ID: <475560.c3749814231@nixpkgs.nixlore.dev>
In-Reply-To: <475560@nixpkgs.nixlore.dev>
References: <475560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475560#issuecomment-3749814231
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests do fail outside of the Nix sandbox on aarch64.

Some of the tests expect to be run on an x86_64 host, with hardcoded `avx` checks:
- https://github.com/obi1kenobi/cargo-semver-checks/blob/v0.45.0/test_crates/unsafe_inherent_method_target_feature_added/new/src/lib.rs#L7
- https://github.com/obi1kenobi/cargo-semver-checks/blob/v0.45.0/test_outputs/query_execution/unsafe_inherent_method_target_feature_added.snap#L9-L11

I tried to skip these as part of https://github.com/NixOS/nixpkgs/pull/433443, but seems the better solution would be to only run checks on x86_64, since more platform specific tests are probably going to be added over time.
