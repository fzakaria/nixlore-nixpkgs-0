From: "linyiru" <linyiru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sasso: init at 0.15.0
Date: Thu, 17 Sep 2026 23:14:21 +0000
Message-ID: <564362.c5722465981@nixpkgs.nixlore.dev>
In-Reply-To: <564362@nixpkgs.nixlore.dev>
References: <564362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564362#issuecomment-5722465981
X-GitHub-Login: linyiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `passthru.tests.compiles-a-stylesheet` and re-ran the review.

The build already runs upstream's whole suite (`cargoTestFlags`) plus `versionCheckHook`, so this covers the layer those cannot: the **installed** binary, driven with the flag set a real dart-sass build script passes, with its output diffed against expected bytes.
```
.button{color:#2a7ae2;padding:8px}.button:hover{color:rgb(10.1976989143%,38.3292821261%,74.9003403014%)}.button .icon+.label{margin-inline-start:4px}
```
The fixture is small but not trivial: `@use "sass:color"`, a variable, arithmetic, `&:hover`, and a sibling combinator inside a nested rule. The part worth pinning is the colour — that CSS Color 4 fractional-channel serialization is what separates a compiler tracking current dart-sass from one pinned to an older release, and nothing about an exit code would notice it drifting.

`nixpkgs-review pr 564362` → `1 package built: sasso`. I checked the test can fail: changing the expected `padding:8px` to `9px` fails the derivation with a readable diff rather than passing quietly.

No `nixos/tests` entry — sasso is a CLI with no NixOS module, so that box stays unticked rather than ticked with something contrived.

Disclosure per the automation/AI policy, separately from the commits: written with Claude Code (Claude Opus 5, `claude-opus-5`) and reviewed by me; the expected bytes above came from running the built binary, not from being written by hand.
