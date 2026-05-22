From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] minimal-bootstrap: trim static outputs
Date: Fri, 22 May 2026 04:42:17 +0000
Message-ID: <522894.c4515028044@nixpkgs.nixlore.dev>
In-Reply-To: <522894@nixpkgs.nixlore.dev>
References: <522894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522894#issuecomment-4515028044
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked this locally on `x86_64-linux` at PR head `0e0ec4db091a08cb5fd96fa4aac1c4801946fbaf`, using Nix 2.32.1.

`nix-build -A minimal-bootstrap.tests.static-tools` passes for me.

I can reproduce the per-package closure numbers in the PR body. The changed static-tool output closures match the table, e.g.:

| package | base | PR |
|---|---:|---:|
| `patchelf-static` | 167.634 MiB | 1.237 MiB |
| `xz-static` | 26.517 MiB | 0.277 MiB |
| `bash-static` | 9.643 MiB | 1.333 MiB |
| `binutils-static` | 42.482 MiB | 21.093 MiB |
| `gawk-static` | 6.001 MiB | 1.549 MiB |
| `findutils-static` | 2.830 MiB | 0.592 MiB |
| `gnumake-static` | 0.963 MiB | 0.325 MiB |
| `diffutils-static` | 0.896 MiB | 0.661 MiB |
| `gnugrep-static` | 0.546 MiB | 0.381 MiB |
| `bzip2-static` | 0.665 MiB | 0.159 MiB |
| `gnutar-static` | 3.772 MiB | 0.826 MiB |

But could not replicate the aggregate stage0 initialPath unique closure row. Measuring the unique NAR-size closure of the realized `stage0.initialPath` outputs via a direct `pkgs/stdenv/linux/stage0.nix` import, I get:

| measurement | base `2fe5055395fe` | PR `0e0ec4db091a` | reduction |
|---|---:|---:|---:|
| stage0 `initialPath` unique output closure | 395.250 MiB | 212.709 MiB | -182.541 MiB (-46.2%) |

Could you give the exact command used for that?
