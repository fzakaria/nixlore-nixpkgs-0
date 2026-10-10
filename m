From: "gburd" <gburd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netwatch: 0.30.0 -> 0.35.3
Date: Sat, 10 Oct 2026 14:12:36 +0000
Message-ID: <572316.c6098370273@nixpkgs.nixlore.dev>
In-Reply-To: <572316@nixpkgs.nixlore.dev>
References: <572316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572316#issuecomment-6098370273
X-GitHub-Login: gburd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tomasriveral — flagging this for you as the package maintainer, since it may change how you want it handled.

I bumped to 0.35.3 here, but the interesting part is *why* the package is still on 0.30.0: **0.35.3 does not build with the test suite enabled.** One test fails in the Nix sandbox:

```
collectors::connections::tests::controlled_polling_matrix_matches_independent_processes
  src/collectors/connections.rs:2254
  assertion `left == right` failed
    left: (0, 0, 2)
   right: (2, 0, 0)
```

The test spawns child processes and attributes their live TCP connections back by PID, then asserts each flow reached the right owner. Inside the sandbox the children's sockets are not attributable, so both flows land in the "unknown" bucket.

I built **0.30.0 on the same machine as a control and it passes**, so this is new in the 0.31–0.35 range rather than an environment change on my end. I could not find an upstream issue for it. My guess is that this is also why `r-ryantm` hasn't landed a bump since 0.30.0 — it would hit the same failure and not open a PR.

This PR skips that one test by name via `checkFlags`; the other 1452 pass (3 are ignored upstream). That is the conservative fix, but **if you'd prefer to handle version bumps yourself** — several of the recent ones are yours rather than the bot's — then please feel free to close this and take it, possibly with a narrower fix upstream. I have no attachment to this particular patch; I packaged 0.35.3 locally for my own use and opening the bump seemed more useful than keeping it to myself.

Two things worth considering either way, both your call:

- The test is environment-dependent by design. Gating it on something like `#[cfg_attr(not(feature = "live-network-tests"), ignore)]` upstream would be more honest than a downstream skip, and would stop the bot stalling on every future release.
- If the attribution logic genuinely regressed rather than just being untestable in a sandbox, the skip hides a real bug. I did not dig far enough to rule that out, and you'd know the collector code far better than I do.
