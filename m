From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cargo: wrong rustc binary with pkgsCross.riscv64.cargo
Date: Fri, 11 Sep 2026 04:58:16 +0000
Message-ID: <429071.c5629704188@nixpkgs.nixlore.dev>
In-Reply-To: <429071@nixpkgs.nixlore.dev>
References: <429071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429071#issuecomment-5629704188
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I traced this to `rustc-wrapper` embedding the build platform's Bash. Cargo runs on RISC-V, but the `rustc` wrapper starts with x86_64 Bash and fails with `Exec format error`.

NixOS/nixpkgs#562139 changes the wrapper to use `runtimeShell`. This selects RISC-V Bash for target packages.
