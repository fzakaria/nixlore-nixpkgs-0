From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhwy: Extend EMU128 borked status to GCC16 on powerpc64-linux
Date: Thu, 05 Nov 2026 22:52:41 +0000
Message-ID: <583192.c6671635283@nixpkgs.nixlore.dev>
In-Reply-To: <583192@nixpkgs.nixlore.dev>
References: <583192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583192#issuecomment-6671635283
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this might actually affect reverse deps too, `libjxl` has *maaaaaaany* failures when `EMU128` is being used (GCC 16), but everything passes when `SCALAR` is being used instead (GCC 15, there's a compile-time check in the headers that disables `EMU128` on GCC <16 [<14 for RISC-V]).

Still doing more testing, but might need to force `SCALAR` to be the fallback on ppc64 by injecting `-DHWY_BROKEN_EMU128` in the cflags of the pkg-config & CMake modules until upstream either figures out what's up or extends the condition?
