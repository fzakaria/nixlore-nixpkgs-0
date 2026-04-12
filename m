From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/documentation/modular-services: discover services via introspection
Date: Sun, 12 Apr 2026 00:46:33 +0000
Message-ID: <509117.r4094386807@nixpkgs.nixlore.dev>
In-Reply-To: <509117@nixpkgs.nixlore.dev>
References: <509117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509117#pullrequestreview-4094386807
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This shallowly evaluates every attr in `pkgs`, which is not acceptable. At the bare minimum, that means evaluating every single `pkgs/by-name/*/*/package.nix` file (and corresponding files for attrs that haven't been moved to `by-name` yet). On IO-bound basis alone, that's too expensive.

On a mid-range SSD using ext4, evaluating the manual takes ~5x longer, and evaluating a minimal NixOS config takes ~3x longer. This is regardless of whether the kernel page cache has these files cached.

| | Page Cache | Eval | Mean [s] | Min [s] | Max [s] |
|:---|---:|---:|---:|---:|---:|
| before | cold | nixos | 3.787 ± 0.727 | 3.524 | 5.854 |
| after | cold | nixos | 11.883 ± 0.151 | 11.680 | 12.105 |
| before | cold | manual | 1.948 ± 0.026 | 1.928 | 2.001 |
| after | cold | manual | 10.721 ± 0.043 | 10.665 | 10.805 |
| before | warm | nixos | 3.014 ± 0.026 | 2.994 | 3.080 |
| after | warm | nixos | 6.965 ± 0.032 | 6.892 | 7.016 |
| before | warm | manual | 1.486 ± 0.014 | 1.461 | 1.503 |
| after | warm | manual | 5.921 ± 0.040 | 5.864 | 5.990 |

(hi I've discovered hyperfine and have been having too much fun with it, can you tell?)
