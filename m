From: "jagu-sayan" <jagu-sayan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scryer: init at 0.17.2
Date: Fri, 28 Aug 2026 14:55:33 +0000
Message-ID: <546327.c5454059440@nixpkgs.nixlore.dev>
In-Reply-To: <546327@nixpkgs.nixlore.dev>
References: <546327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546327#issuecomment-5454059440
X-GitHub-Login: jagu-sayan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 It's the first thing I tried! I added `CARGO_PROFILE_RELEASE_LTO = "thin"` and `CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "16"` to the `env` attribute. The build fits in memory, but `checkPhase` still took ~100 minutes, compared to 14 minutes with `checkType = "debug"` on my machine.

It already compiles twice in my tests with `checkType = "release"` (running `nixpkgs-review pr 546327` or `nix-build -A scryer --cores 4`). The check-phase log shows the whole tree rebuilding (`serde`, `tokio`, …) even when both phases use the same profile, because the dev-dependencies pulled in by `cargo test` (`criterion`, `wiremock`, …) change feature resolution, so nothing from `buildPhase` is reused. `checkPhase` even compiles more than once on its own: every workspace crate is built both as a library and as a test harness, plus one binary per integration test file. `debug` doesn't add a compile — it just makes the unavoidable ones much cheaper.

If you have a solution to avoid that, happy to hear it :smile:
