From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verible: fix build on aarch64-darwin
Date: Wed, 15 Jul 2026 17:21:52 +0000
Message-ID: <541557.c4983428188@nixpkgs.nixlore.dev>
In-Reply-To: <541557@nixpkgs.nixlore.dev>
References: <541557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541557#issuecomment-4983428188
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hzeller the error is some variant of the follows:
```
In file included from external/abseil-cpp~/absl/hash/internal/hash.cc:15:
external/abseil-cpp~/absl/hash/internal/hash.h:86:10: error: module abseil-cpp~//absl/hash:hash does not depend on a module exporting 'arm_acle.h'
   86 | #include <arm_acle.h>
      |          ^
1 error generated.
Use --verbose_failures to see the command lines of failed build steps.
INFO: Elapsed time: 49.615s, Critical Path: 6.20s
INFO: 5368 processes: 5014 internal, 354 processwrapper-sandbox.
ERROR: Build did NOT complete successfully
```
There are several abseil-cpp modules that use SIMD which is why I did a project-global disable instead of one specific `substituteInPlace`.

Edit. To clarify, the problem has nothing to do with Verible, but rather with one of its dependencies (abseil-cpp).
