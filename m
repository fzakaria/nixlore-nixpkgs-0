From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.botan-low: Enable testcases again
Date: Sat, 10 Jan 2026 12:36:28 +0000
Message-ID: <472498.c3732570261@nixpkgs.nixlore.dev>
In-Reply-To: <472498@nixpkgs.nixlore.dev>
References: <472498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472498#issuecomment-3732570261
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for the record, I tried to build the package with all the tests in QEMU ARM64 emulation mode, where the rng-instructions are present in the CPU, and the rdrand variants on rng tests still fail. Based on my quick glance on the source code of the Botan C++ library: there is no separate support for ARMv8.5-A FEAT_RNG instructions, they only have support for Intel's rdrand and PowerPC's random extension. https://github.com/randombit/botan/blob/master/src/lib/rng/processor_rng/processor_rng.cpp#L64 I'm curious why it works on macOS, possibly the Clang's rdrand compiler intrinsics automatically make it use ARM64 version of the same functionality?
