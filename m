From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blint: 3.0.5 -> 4.0.1; python3Packages.{multi-demangle, wasm-tools}: init
Date: Sun, 08 Nov 2026 13:52:52 +0000
Message-ID: <584909.c6722337276@nixpkgs.nixlore.dev>
In-Reply-To: <584909@nixpkgs.nixlore.dev>
References: <584909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584909#issuecomment-6722337276
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can reproduce this locally. Dunno why [`uid-range` is needed here](https://github.com/eljamm/nixpkgs-review-gha/actions/runs/42476571785/job/128719170655#step:6:5253) ...

https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/blint.nix#L17

This is because `nixosTests.blint` uses the new `containers` NixOS test framework - which requires `auto-allocate-uids cgroups uid-range`. Tbh - I don't know how much value this test provides, and can/should probably be converted to a `runCommand` test.
