From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.riscv64.onnxruntime
Date: Mon, 30 Mar 2026 04:15:42 +0000
Message-ID: <462791.c4152035893@nixpkgs.nixlore.dev>
In-Reply-To: <462791@nixpkgs.nixlore.dev>
References: <462791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462791#issuecomment-4152035893
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into this. There are actually three issues blocking the cross build:

1. `doCheck` is true when cross-compiling, so CMake tries to build unit tests. GTest can't be found because it's in `nativeCheckInputs` (build platform only), and `FETCHCONTENT_FULLY_DISCONNECTED` blocks downloading it. The test binaries wouldn't be runnable on the build machine anyway.

2. `pythonSupport` defaults to `true`, but CMake's FindPython runs the build-platform Python to detect NumPy, which can't find the target-platform's headers. This is the error you're seeing.

3. `protobuf` is only in `nativeBuildInputs` (for `protoc`), so the linker picks up the x86_64 `libprotobuf-lite.so` instead of the riscv64 one. You'd hit this after fixing the first two.

I have a local fix that gets it building. I'll clean it up and open a PR.
