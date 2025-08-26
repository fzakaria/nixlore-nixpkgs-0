From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI labelling and branch for PRs that rebuild all NixOS tests
Date: Tue, 26 Aug 2025 18:48:54 +0000
Message-ID: <437208.c3225333864@nixpkgs.nixlore.dev>
In-Reply-To: <437208@nixpkgs.nixlore.dev>
References: <437208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437208#issuecomment-3225333864
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kernel updates happen every week and are pretty important for both security and bug fixes. Rebuilding all NixOS tests is expensive to do multiple times within the same week, but a couple thousand test jobs every week hasn’t been a huge problem so far. It takes a non‐trivial fraction of Hydra time, but provides high value, and doesn’t seem to delay channel updates significantly. It would be very unfortunate to make those updates go through `staging` if we don’t have to. It may become necessary at some point, and perhaps if we get really good about avoiding `staging` → `master` sometimes taking over a month it may not even be too painful, but the standard practice is to merge kernel updates into `master` in batches; this is only about improving that process.

Non‐kernel updates that rebuild all NixOS tests could go into `staging`, yes. But if we’re already batching up kernel PRs, it’s no additional cost to let other things that rebuild NixOS tests come along for the ride, and we’ve previously given awkward advice like “you can merge these `ruff` or `nix` PRs into `staging-next` when it’s active to get them quicker, since we don’t build NixOS tests there”.
