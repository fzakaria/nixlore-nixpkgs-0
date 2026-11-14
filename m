From: "pixelcmnd" <pixelcmnd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rift-wm: 0.6.7 -> 0.8.5
Date: Sat, 14 Nov 2026 18:58:24 +0000
Message-ID: <576297.r5906569650@nixpkgs.nixlore.dev>
In-Reply-To: <576297@nixpkgs.nixlore.dev>
References: <576297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576297#pullrequestreview-5906569650
X-GitHub-Login: pixelcmnd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested this on aarch64-darwin with both `nix-build -A rift-wm --no-out-link` and `nixpkgs-review pr 576297`.

the package compiles, but checkPhase appears to hang. cargo test starts 909 tests, and several reactor tests don't seem to finish. nixpkgs-review was still in checkPhase after 20 minutes.

some examples:
- `actor::reactor::animation::tests::display_transfer_resets_scrolling_frames_and_preserves_tiling`
- `actor::reactor::animation::tests::space_snapshot_preserves_animation_until_presentation_changes`
- `actor::reactor::gesture::tests::live_scroll_coalesces_app_writes_and_reconciles_once_at_lift`

i ran into the same issue while working on #587994. switching to cargo-nextest and excluding the problematic reactor tests got the build working. i also had to exclude one menu bar layout test because CoreText returns different font metrics in the nix build environment. the remaining tests passed.

the full upstream test suite passed when i ran it directly from the rift checkout, outside the nix build.
i also noticed that @cybardev got a successful `nixpkgs-review` result on the same commit, so this might depend on the local nix build environment. 

the test configuration i used is in #587994 if you want to check it.
