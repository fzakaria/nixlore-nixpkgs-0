From: "palfrey" <palfrey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llvm_22
Date: Thu, 26 Feb 2026 20:17:06 +0000
Message-ID: <487193.c3968995469@nixpkgs.nixlore.dev>
In-Reply-To: <487193@nixpkgs.nixlore.dev>
References: <487193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487193#issuecomment-3968995469
X-GitHub-Login: palfrey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/320729297/nixlog/2 had a little more info
```
GTEST_OUTPUT=json:/nix/var/nix/builds/nix-18893-4104047936/llvm-src-22.1.0-rc2/llvm/build/unittests/Support/./SupportTests-LLVM-Unit-90372-7-13.json GTEST_SHUFFLE=0 GTEST_TOTAL_SHARDS=13 GTEST_SHARD_INDEX=7 /nix/var/nix/builds/nix-18893-4104047936/llvm-src-22.1.0-rc2/llvm/build/unittests/Support/./SupportTests
--

Script:
--
/nix/var/nix/builds/nix-18893-4104047936/llvm-src-22.1.0-rc2/llvm/build/unittests/Support/./SupportTests --gtest_filter=ProgramEnvTest.TestExecuteEmptyEnvironment
--
dyld[66828]: Library not loaded: /nix/store/qr5yw8vvjaiq6x67zvj36gg9spbkkpc8-llvm-22.1.0-rc2-lib/lib/libLLVM.dylib
  Referenced from: <FB6C1BD0-EC32-3F92-817C-C23B9EABF9C8> /nix/var/nix/builds/nix-18893-4104047936/llvm-src-22.1.0-rc2/llvm/build/unittests/Support/SupportTests
  Reason: tried: '/nix/store/qr5yw8vvjaiq6x67zvj36gg9spbkkpc8-llvm-22.1.0-rc2-lib/lib/libLLVM.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/qr5yw8vvjaiq6x67zvj36gg9spbkkpc8-llvm-22.1.0-rc2-lib/lib/libLLVM.dylib' (no such file), '/nix/store/qr5yw8vvjaiq6x67zvj36gg9spbkkpc8-llvm-22.1.0-rc2-lib/lib/libLLVM.dylib' (no such file)
/nix/var/nix/builds/nix-18893-4104047936/llvm-src-22.1.0-rc2/llvm/unittests/Support/ProgramTest.cpp:704: Failure
Expected equality of these values:
  0
  RetCode
    Which is: -2


/nix/var/nix/builds/nix-18893-4104047936/llvm-src-22.1.0-rc2/llvm/unittests/Support/ProgramTest.cpp:704
Expected equality of these values:
  0
  RetCode
    Which is: -2
```
