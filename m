From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootVisionFive2: Remove overrideAttrs from opensbi
Date: Wed, 06 Aug 2025 11:11:01 +0000
Message-ID: <431413.c3159718010@nixpkgs.nixlore.dev>
In-Reply-To: <431413@nixpkgs.nixlore.dev>
References: <431413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431413#issuecomment-3159718010
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I can reword the message a bit. Non-PIE-capable toolchains are no longer supported by OpenSBI:

> Toolchains with Position Independent Executable (PIE) support like riscv64-linux-gnu-gcc, riscv64-unknown-freebsd-gcc, or Clang/LLVM are required in order to generate PIE firmware images that can run at arbitrary address with appropriate alignment. Bare-metal GNU toolchains (e.g. riscv64-unknown-elf-gcc) cannot be used. Clang/LLVM can still generate PIE images if a bare-metal triple is used (e.g. -target riscv64-unknown-elf).

https://github.com/riscv-software-src/opensbi?tab=readme-ov-file#required-toolchain-and-packages

See also: https://github.com/riscv-software-src/opensbi/commit/f3dfa6488fcd39ce96d14294a2bacf7b7a152288
