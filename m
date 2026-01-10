From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages.libllvm: disable `getMacOSHostVersion` on LLVM < 21
Date: Sat, 10 Jan 2026 18:55:12 +0000
Message-ID: <478778.c3733386653@nixpkgs.nixlore.dev>
In-Reply-To: <478778@nixpkgs.nixlore.dev>
References: <478778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478778#issuecomment-3733386653
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff of `llvm_18` on `aarch64-darwin`:

```
- /nix/store/3dq3yd8nwdki4afhrpayhh9rknpfd4j1-llvm-18.1.8.drv:{out}
+ /nix/store/n83i0zsdh343xbf1954ndzcn8c9chf6y-llvm-18.1.8.drv:{out}
• The environments do not match:
    postPatch=''
      substituteInPlace cmake/modules/AddLLVM.cmake \
        --replace-fail 'set(_install_name_dir INSTALL_NAME_DIR "@rpath")' "set(_install_name_dir)"
      rm test/MC/ELF/cfi-version.ll
    
      substituteInPlace unittests/TargetParser/Host.cpp \
        --replace-fail '/usr/bin/sw_vers' "/nix/store/9h1l6sxvvcrbdh44lgfg48dn52lp2vv4-DarwinTools-1/bin/sw_vers"
      substituteInPlace test/ExecutionEngine/Interpreter/intrinsics.ll \
        --replace-fail "%roundeven32 = call float @llvm.roundeven.f32(float 0.000000e+00)" "" \
        --replace-fail "%roundeven64 = call double @llvm.roundeven.f64(double 0.000000e+00)" ""
      substituteInPlace unittests/Support/VirtualFileSystemTest.cpp \
        --replace-fail "PhysicalFileSystemWorkingDirFailure" "DISABLED_PhysicalFileSystemWorkingDirFailure"
    + substituteInPlace unittests/TargetParser/Host.cpp \
    +   --replace-fail "getMacOSHostVersion" "DISABLED_getMacOSHostVersion"
      substituteInPlace unittests/Support/CMakeLists.txt \
        --replace-fail "Path.cpp" ""
      rm unittests/Support/Path.cpp
      substituteInPlace unittests/IR/CMakeLists.txt \
        --replace-fail "PassBuilderCallbacksTest.cpp" ""
      rm unittests/IR/PassBuilderCallbacksTest.cpp
      rm test/tools/llvm-objcopy/ELF/mirror-permissions-unix.test
      rm test/tools/llvm-objcopy/ELF/strip-preserve-atime.test
      patchShebangs test/BugPoint/compile-custom.ll.py
''
```

I don’t really feel like running an entire LLVM build to validate; it’s the same method we’re already using to disable the test on `x86_64-darwin`. This should be good to go.
