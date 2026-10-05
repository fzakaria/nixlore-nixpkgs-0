From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openvino-intel-npu-compiler: init at 2026.38-rc1
Date: Mon, 05 Oct 2026 06:44:51 +0000
Message-ID: <570230.c5989499965@nixpkgs.nixlore.dev>
In-Reply-To: <570230@nixpkgs.nixlore.dev>
References: <570230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570230#issuecomment-5989499965
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 Sorry for pinging so many people, I cut it down to the OpenVINO and NPU maintainers.

Re "why the indirection":

`libopenvino_intel_npu_plugin.so` loads its compiler loader and Level Zero with `dlopen`,
not the linker, so there's no DT_NEEDED entry for autoPatchelfHook to patch. It looks for
the compiler loader next to `libze_intel_npu.so`, which is why the module puts
`openvino-intel-npu-compiler` in `/run/opengl-driver/lib`, next to the driver, and why the
openvino package needs the Level Zero RUNPATH.

Without those paths it fails on the host with

    Cannot load library ".../openvino/libopenvino_intel_npu_compiler_loader.so":
    cannot open shared object file: No such file or directory

and NPU drops out of `available_devices`, so callers fall back to CPU. Locally I had to set
`LD_LIBRARY_PATH=${level-zero}/lib:/run/opengl-driver/lib` to run it at all; this removes
the need for that.
