From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: reduce // merges, optimize ++ chains across hot paths
Date: Sun, 05 Apr 2026 00:16:32 +0000
Message-ID: <506793.c4187973837@nixpkgs.nixlore.dev>
In-Reply-To: <506793@nixpkgs.nixlore.dev>
References: <506793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506793#issuecomment-4187973837
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `list.bytes` +7.5% investigation

Bisected to the `extendDerivation` restructuring in `lib/customisation.nix` (commit b7100c4).

**Root cause**: The optimization trades `//` merges for `++` list concatenation. Per `extendDerivation` call (~920K calls in full eval):
- **Old**: 4 `//` merges, no extra lists
- **New**: 2 `//` merges, but `outputsList ++ [{all}, {drvPath}, {outPath}]` allocates a 4-element list

**Net effect is positive** — the allocation shifts from attrsets to lists:

| metric | baseline | optimized | delta |
|---|---|---|---|
| sets.bytes | 6,521 MB | 6,458 MB | **-63 MB** |
| list.bytes | 375 MB | 410 MB | +35 MB |
| **sets + list combined** | **6,897 MB** | **6,868 MB** | **-28 MB net** |
| gc.totalBytes | 15,802 MB | 15,785 MB | **-16 MB** |

The `list.bytes` increase is fully offset by `sets.bytes` decrease. Overall GC allocation is down.
