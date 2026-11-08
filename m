From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] profile-sync-daemon: 6.50 -> 8.0
Date: Sun, 08 Nov 2026 00:12:33 +0000
Message-ID: <581481.r5815698182@nixpkgs.nixlore.dev>
In-Reply-To: <581481@nixpkgs.nixlore.dev>
References: <581481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581481#pullrequestreview-5815698182
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> Unfortunately I don't think I'd be able to maintain this package, especially as I don't use psd anymore :(
>
> -- https://github.com/NixOS/nixpkgs/pull/571950#issuecomment-6630751080

The `profile-sync-daemon` version `7.04` may wipe browser profiles at startup and fails to start due to symlink errors. @Dev380, was version `7.04` tested?

> Updates profile-sync-daemon to 8.0: https://github.com/graysky2/profile-sync-daemon/releases/tag/v8.0

Version `8.0` contains critical data-safety patches and seems to resolve the symlink failures.

I suggest reverting https://github.com/NixOS/nixpkgs/pull/571950 or quickly getting this PR merge-ready. Unfortunately, I do not currently have the bandwidth to resolve this issue.

> Updated using `nix run nixpkgs#nix-update -- profile-sync-daemon --version=v8.0` against the nixpkgs repo.

Testing this PR in my setup no longer wipes browser profiles, but results in the following service startup failure:

> ```
> Error: To use overlayfs mode, install fuse-overlayfs and fuse3
> ```

For reference, I temporarily downgraded `profile-sync-daemon` to version `6.50` in my setup without issues.

---

CC: @TheStachelfisch (https://github.com/nix-community/home-manager/pull/6230), @danjujan (https://github.com/nix-community/home-manager/pull/6230)
