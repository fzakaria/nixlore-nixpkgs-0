From: "Irgendeinwer" <Irgendeinwer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [26.05] rush-lyrics: init at 7.2.0
Date: Mon, 28 Sep 2026 14:42:49 +0000
Message-ID: <560856.c5872291374@nixpkgs.nixlore.dev>
In-Reply-To: <560856@nixpkgs.nixlore.dev>
References: <560856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560856#issuecomment-5872291374
X-GitHub-Login: Irgendeinwer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ArtifyCZ

> Why is the package limited just to `x86_64-linux`? It runs on JVM, does it not support `aarch64-linux` nor `aarch64-darwin`?

- `aarch64-darwin`: It won't work because `rush-lyrics` relies on MPRIS (D-Bus interface) via `playerctl` → not available on darwin
- `aarch64-linux`: I copied the platform targets from upstream `rush-lyrics`, which only targets `x86_64-linux` in its own build. It might work fine on `aarch64-linux`, but I didn't test it yet. I guess I should open a separate PR to add the target to master.
EDIT: I added a commit to support `aarch64-linux` to my recent version bump PR: https://github.com/NixOS/nixpkgs/pull/567570 ^^

> *Also, I personally would prefer next time to use cherry-pick and add additional commit with changes needed for the backport, as there's a check in GitHub Actions that the cherry-picked commits are the same.*

Thanks for the tip, I'll do that next time :)
EDIT: I cherry-picked the commits and added a followup commit for toolchain adaption.
