From: "mirdukkkkk" <mirdukkkkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go: built binaries are not PIEs
Date: Mon, 02 Nov 2026 16:33:05 +0000
Message-ID: <582185.c6582496051@nixpkgs.nixlore.dev>
In-Reply-To: <582185@nixpkgs.nixlore.dev>
References: <582185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582185#issuecomment-6582496051
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested the approach from the blog post on `xray` (buildGoModule, 26.3.27, Go 1.26.10, x86_64-linux).

Result: `static-pie linked`, no INTERP header, ELF type DYN, GNU_RELRO present, binary starts fine.

Config used:
- glibc.static in buildInputs
- `export GOFLAGS="$GOFLAGS -buildmode=pie"` in preBuild
- ldflags += [ "-linkmode=external" "-extldflags=-static-pie" ]

-race: `-buildmode=pie` together with `-race` fails on linux/amd64 with "-buildmode=pie not supported when -race is enabled on linux/amd64" (error from `go build` itself, Go 1.26.10). So any PIE-by-default solution must skip PIE when -race is set, which likely explains the breakage that led to the revert in #461615.

Not tested: CGO_ENABLED=0 packages, other architectures.
