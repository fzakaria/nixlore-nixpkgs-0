From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openvino-intel-npu-compiler: init at 2026.38-rc1
Date: Mon, 05 Oct 2026 07:23:07 +0000
Message-ID: <570230.c5989968628@nixpkgs.nixlore.dev>
In-Reply-To: <570230@nixpkgs.nixlore.dev>
References: <570230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570230#issuecomment-5989968628
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Digging further, I traced the lookup to the driver's Vcl::Vcl() (https://github.com/intel/linux-npu-driver/blob/v1.38.0/umd/level_zero_driver/source/ext/vcl_symbols.hpp#L66-L87) with `strace -k`. My earlier comment incorrectly attributed it to the OpenVINO plugin.

We can patch the lookup to `${lib.getLib openvino-intel-npu-compiler}/lib/libopenvino_intel_npu_compiler_loader.so` and drop the compiler entry from `hardware.graphics.extraPackages`. That would keep the existing lazy loading, but make the compiler a mandatory driver dependency. Locally, the compiler output is about 142 MiB and adds about 151 MiB to the existing driver's runtime closure. Compiler updates would also rebuild the driver.

There is also an upstream `NPU_ALT_DEPENDENCY_PATH` environment override, but it requires `-DENABLE_NPU_ALT_DEPENDENCY_PATH_OVERRIDE=ON`, which is currently off. We could enable that and let application wrappers point to the compiler package instead. The compiler dependency would then belong to the wrapper rather than every driver installation.

I'd go with the direct store-path patch and make the compiler a driver dependency, removing the extra module entry. I'll test compilation and inference on my NPU before updating the PR. Does the added dependency raise any concerns?
