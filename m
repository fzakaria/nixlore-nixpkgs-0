From: "xilec" <xilec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.3
Date: Sat, 25 Apr 2026 10:52:47 +0000
Message-ID: <507754.c4319213624@nixpkgs.nixlore.dev>
In-Reply-To: <507754@nixpkgs.nixlore.dev>
References: <507754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507754#issuecomment-4319213624
X-GitHub-Login: xilec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@totoroot thanks for the independent verification on `aarch64-darwin` — really appreciated.

Heads-up: the current Nix packaging lives in [philocalyst/nixpkgs#1](https://github.com/philocalyst/nixpkgs/pull/1) (PR into philocalyst's `handy` branch, which is the head of this nixpkgs PR). It already includes the same four `use-nix-swift.patch` hunks you ended up with (`SDKROOT`, `SWIFTC`, drop-`xcrun`, `-parse-as-library`) plus `apple-sdk_26` for Apple Intelligence and per-platform `frontendDeps` hashes. `src` is temporarily pinned to the head of cjpais/Handy#1316 (`1a683fb`), so on `aarch64-darwin` it builds end-to-end without copying anything into your dotfiles:

```bash
nix-build https://github.com/xilec/nixpkgs/archive/handy-cross-platform-deps.tar.gz -A handy
```

One caveat: `x86_64-darwin` currently `throw`s because GitHub Actions retired the free `macos-13` Intel pool and we have no self-hosted Intel Mac to compute the `frontendDeps` hash. `aarch64-darwin` is fine.

If you do hit anything on the way, a note on philocalyst/nixpkgs#1 would be valuable — a second pair of eyes on the `aarch64-darwin` build path before this lands in nixpkgs would help.
