From: "larsmoil" <larsmoil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: drop toolchain references from the LTO libpython on darwin
Date: Thu, 29 Oct 2026 19:05:17 +0000
Message-ID: <569465.c6505856808@nixpkgs.nixlore.dev>
In-Reply-To: <569465@nixpkgs.nixlore.dev>
References: <569465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569465#issuecomment-6505856808
X-GitHub-Login: larsmoil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm the cause independently on aarch64-darwin (nixpkgs 3ec636362e18): in `python3-3.14.8` and `python3-3.11.17`, `libpython3.x.a` is the only file that holds the `clang-wrapper-21.1.8` and `apple-sdk-14.4` hashes. Through those two, llvm, clang and the SDK add about 1.1 GiB to the closure of anything that ships a Python. In my dev shell, google-cloud-sdk and a uv2nix-built CLI both carry it, so this fix would take roughly a quarter off the shell in my instance.

The "about 1.1GiB" above consists of: llvm-lib 379 MiB, apple-sdk 328 MiB, clang-lib 288 MiB, llvm 100 MiB, clang 44 MiB and libcxx 12 MiB
