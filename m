From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npb: 1.2.2 -> 1.3.0
Date: Tue, 08 Dec 2026 13:09:14 +0000
Message-ID: <599056.r6241197837@nixpkgs.nixlore.dev>
In-Reply-To: <599056@nixpkgs.nixlore.dev>
References: <599056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599056#pullrequestreview-6241197837
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Chasing my own curiosity: the `aws-lc` dependency comes from this line in `Cargo.lock`: https://github.com/samestep/npb/blob/d8da4be29ea06c8cea5156546ac66ab892315a77/Cargo.lock#L631

That in turn comes from [the latest release of rustls](https://github.com/rustls/rustls/releases/tag/v%2F0.23.48), which made the change at least in part as a move towards preferring post-quantum encryption algorithms.

Output from `nix run github:NixOS/nixpkgs\?ref=pull/599056/merge#npb -- --base upstream/nixpkgs-unstable --pr 599056`:

## [`npb`](https://github.com/samestep/npb/tree/v1.3.0) · 9166c1c574e359658c018c4a8a852ded7e553a18 → 9166c1c574e359658c018c4a8a852ded7e553a18\*
```sh
npb -s x86_64-linux --base 9166c1c574e359658c018c4a8a852ded7e553a18 --head 9166c1c574e359658c018c4a8a852ded7e553a18 --patch d313b3f63dff758aa2abda6506f13126c7760c91...530e6dbcb9ebec5102dc9410d5c625e6e456b7b0
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 1 package
- `npb`

Reviewed-by: me-and <me-and@users.noreply.github.com>
