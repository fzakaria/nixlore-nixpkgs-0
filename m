From: "spotdemo4" <spotdemo4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] go_1_{26,27}: drop useless dependency for Windows; mark as supported
Date: Sat, 14 Nov 2026 01:30:37 +0000
Message-ID: <565671.c6869391878@nixpkgs.nixlore.dev>
In-Reply-To: <565671@nixpkgs.nixlore.dev>
References: <565671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565671#issuecomment-6869391878
X-GitHub-Login: spotdemo4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pointed Claude at this with ssh access to a Windows host if it's helpful:

  opus 5.5 summary
Tested the tip on a real Windows 10 host.

Cross-built CGO programs (mingwW64 + ucrt64, Go 1.26 and 1.27; plain C, C++ `std::thread` with mcfgthread, and pthreads via `windows.pthreads`) all build and run correctly. Dropping the `threads` dependency causes no problems there; gcc already brings in `threadsCross` itself.

The Windows-hosted toolchain mostly works (stdlib tests pass), but `go build` fails out of the box: the baked-in default `CC`/`CXX` is a `/nix/store/...` path, which Go on Windows rejects as relative (`CC environment variable is relative; must be absolute path`), even with `CGO_ENABLED=0`. Adding `CC=gcc` and `CXX=g++` to `$out/share/go/go.env` when the host is Windows fixes it. I'd want that, or to hold off on marking Windows as supported.

Minor: the Windows output also ships the Linux `go`/`gofmt` ELF binaries in `share/go/bin` (linked from `$out/bin`). In `module.nix`, `CGO_ENABLED == 1` misses packages that set `"1"` as a string (e.g. `pkgsStatic.enpass-cli` loses `-linkmode=external`).
