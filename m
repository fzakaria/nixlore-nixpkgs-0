From: "27Aaron" <27Aaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magpie: init at 0.1.1290
Date: Mon, 19 Oct 2026 05:38:24 +0000
Message-ID: <575839.c6260487128@nixpkgs.nixlore.dev>
In-Reply-To: <575839@nixpkgs.nixlore.dev>
References: <575839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575839#issuecomment-6260487128
X-GitHub-Login: 27Aaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review — all three points were fair, and I've addressed them.

1. `installCheckPhase` is now `versionCheckHook`. I kept only the macOS checks (`codesign --verify --deep --strict` and the minimum system version in `Info.plist`), because a bundle can build fine and still fail to launch without them.

2. The `postPatch` edits are now `nix-support.patch`. One substitution stays in `postPatch`: the autostart entry has to name the wrapper, whose store path only exists at build time, so the patch leaves an `@self@` placeholder that is replaced with `$out/bin/magpie`.

3. The static `.desktop` file is gone in favour of `makeDesktopItem` and `copyDesktopItems`. `copyDesktopItems` runs after `postInstall`, so pinning `Exec` to the wrapper happens in `preFixup` instead.

Both `magpie` and `magpie-cli` build and pass their install checks on x86_64-linux. I also built and ran both on aarch64-linux and aarch64-darwin.

Thanks for the detailed notes — the `makeDesktopItem` and patch-file points are ones I'll carry into future packages.
