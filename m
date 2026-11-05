From: "seberm" <seberm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clightning: 26.06.9 -> 26.06.10
Date: Thu, 05 Nov 2026 09:48:53 +0000
Message-ID: <583251.c6654869671@nixpkgs.nixlore.dev>
In-Reply-To: <583251@nixpkgs.nixlore.dev>
References: <583251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583251#issuecomment-6654869671
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@prusnak builds fine now (x86_64-linux & aarch64-darwin).

---

Retested at the same commit (675401fb), without the `postUnpack` change:

- **x86_64-linux:** builds, and `lightningd --version` reports `v26.06.10`.
- **aarch64-darwin:** builds, and `lightningd --version` and `lightning-cli --version` both report `v26.06.10`. The binaries are native arm64 Mach-O.

My earlier hang depended on the clock. Every file in the release zip is dated `2026-11-05 00:00`, so builds before that time looped on `./configure --reconfigure`. That time has passed, so it no longer blocks this PR.

Optional follow-up: upstream seems to date the files with the release date, so a future point release built the same day may hang the same way, and so may its backport. Resetting the mtimes avoids that:

```nix
  postUnpack = ''
    find "$sourceRoot" -exec touch -h -d @1 {} +
  '';
```

Unrelated nit for a separate cleanup: the build warns that `substituteInPlace --replace` is deprecated, from the `libwally-core/tools/autogen.sh` patch. This PR doesn't touch that line.

LGTM. The hash matches upstream's `SHA256SUMS-v26.06.10`.
