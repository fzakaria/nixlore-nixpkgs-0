From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] arc_unpacker: fix aarch64 build
Date: Mon, 17 Nov 2025 16:25:44 +0000
Message-ID: <458984.c3542770711@nixpkgs.nixlore.dev>
In-Reply-To: <458984@nixpkgs.nixlore.dev>
References: <458984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458984#issuecomment-3542770711
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The aarch64-linux build was already broken, as it was merely ignoring tests. The test output suggests that this failure is also caused by discrepancies in floating-point calculations.  Since the calculations run in a loop and utilize results from previous iterations, the differences between the actual and expected results grow bigger and bigger. This explains why my fix to the test didn't work for this test case.

As for why the test case passes on x86-linux, x86-darwin, and aarch64-darwin, but fails on aarch64-linux, it could be caused by differences in how Clang and GCC compiles the code for aarch64.
