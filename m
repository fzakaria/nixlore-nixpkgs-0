From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cargo-llvm-cov
Date: Sun, 01 Nov 2026 20:22:35 +0000
Message-ID: <576588.c6563387047@nixpkgs.nixlore.dev>
In-Reply-To: <576588@nixpkgs.nixlore.dev>
References: <576588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576588#issuecomment-6563387047
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cause: rustc is built against LLVM 21, but its bundled profiler runtime follows LLVM 23, so instrumented binaries segfault at exit. Fixed on staging by aa0cf492b8fb (rustc: use llvmPackages_23).
