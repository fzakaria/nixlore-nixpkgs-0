From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openvino-intel-npu-compiler: init at 2026.38-rc1
Date: Fri, 30 Oct 2026 13:17:27 +0000
Message-ID: <570230.rc4424018502@nixpkgs.nixlore.dev>
In-Reply-To: <570230.rc4404155751@nixpkgs.nixlore.dev>
References: <570230@nixpkgs.nixlore.dev> <570230.rc4404155751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570230#discussion_r4424018502
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvino-intel-npu-compiler/fix-install-layout.patch b/pkgs/by-name/op/openvino-intel-npu-compiler/fix-install-layout.patch

I dropped the patch instead: `installPhase` now moves `cid/lib` and `cid/include` to `$out` and deletes the rest of the bundle.

The `cid/` layout is intentional: CiD is installed as a self-contained bundle ([`INSTALL_DESTINATION` is `cid`](https://github.com/openvinotoolkit/npu_compiler/blob/npu_ud_2026_38_rc1/src/CMakeLists.txt#L41-L47)), upstream's [build docs](https://github.com/openvinotoolkit/npu_compiler/blob/npu_ud_2026_38_rc1/src/vpux_driver_compiler/docs/build/build_with_cmake_presets_linux.md?plain=1#L110) install it with `--prefix $(pwd)/`, and the [FAQ](https://github.com/openvinotoolkit/npu_compiler/blob/npu_ud_2026_38_rc1/src/vpux_driver_compiler/docs/FAQ.md?plain=1#L37) advises against `--prefix /usr`. intel/linux-npu-driver also [depends on it](https://github.com/intel/linux-npu-driver/blob/v1.38.0/compiler/npu_compiler_build.cmake#L20), so changing the default upstream would break its build.
