From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dunamai: skip broken Git v3 tests
Date: Tue, 13 Oct 2026 22:12:26 +0000
Message-ID: <573791.c6156293549@nixpkgs.nixlore.dev>
In-Reply-To: <573791@nixpkgs.nixlore.dev>
References: <573791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573791#issuecomment-6156293549
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And confirmed this fixes things if breaking changes are enabled. (Different base because #572076 has made it into "master", but #567405 is still in "staging", and that combination means evaluation failures on "master" at the moment 😢)

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · 8edc0c72e3a38faf5434e40d1f19431125fe4b30 → cb56df85d9a67e6c1e215b56e1dd4e1788ca9ec4

Expand this for a reproducible command.
```sh
npb --base 8edc0c72e3a38faf5434e40d1f19431125fe4b30 --head cb56df85d9a67e6c1e215b56e1dd4e1788ca9ec4 --overlay 'final: prev: { git = prev.git.override { withBreakingChanges = true; }; }' -p python313Packages.dunamai -p python314Packages.dunamai -s x86_64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

❌ → ✅ · 2 packages
- `python313Packages.dunamai`
- `python314Packages.dunamai`
