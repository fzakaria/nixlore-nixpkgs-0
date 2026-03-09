From: "jljusten" <jljusten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.torchao: 0.16.0 -> 0.17.0; python3Packages.executorch: 1.0.1 -> 1.2.0
Date: Mon, 09 Mar 2026 00:55:28 +0000
Message-ID: <493844.c4020453164@nixpkgs.nixlore.dev>
In-Reply-To: <493844@nixpkgs.nixlore.dev>
References: <493844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493844#issuecomment-4020453164
X-GitHub-Login: jljusten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I swapped out your `torchao` and `torchtune` patches for #497717, which allowed the build to proceed to `executorch`. Unfortunately, the `executorch` build failed with:

```
RPATH of binary /nix/store/2c9aqnsg3qpdqp8sr9lzllif7qjx01wk-python3.13-executorch-1.1.0/lib/python3.13/site-packages/executorch/extension/llm/custom_ops/libcustom_ops_aot_lib.so contains a forbidden reference to /build/
RPATH of binary /nix/store/2c9aqnsg3qpdqp8sr9lzllif7qjx01wk-python3.13-executorch-1.1.0/lib/python3.13/site-packages/executorch/extension/llm/runner/_llm_runner.cpython-313-x86_64-linux-gnu.so contains a forbidden reference to /build/
RPATH of binary /nix/store/2c9aqnsg3qpdqp8sr9lzllif7qjx01wk-python3.13-executorch-1.1.0/lib/python3.13/site-packages/executorch/kernels/quantized/libquantized_ops_aot_lib.so contains a forbidden reference to /build/
```

Using `patchelf --print-rpath`, I got:

```
/build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out::/nix/store/2c9aqnsg3qpdqp8sr9lzllif7qjx01wk-python3.13-executorch-1.1.0/lib:/nix/store/l5bhqg37vhpyx5qn9rasiq0w6vxz8zdc-python3.13-torch-2.10.0-lib/lib:/nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib:/nix/store/ihpdbhy4rfxaixiamyb588zfc3vj19al-gcc-15.2.0-lib/lib
/build/executorch/pip-out/temp.linux-x86_64-cpython-313/cmake-out::/nix/store/2c9aqnsg3qpdqp8sr9lzllif7qjx01wk-python3.13-executorch-1.1.0/lib:/nix/store/l5bhqg37vhpyx5qn9rasiq0w6vxz8zdc-python3.13-torch-2.10.0-lib/lib:/nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib:/nix/store/ihpdbhy4rfxaixiamyb588zfc3vj19al-gcc-15.2.0-lib/lib:/nix/store/w0cknazrnn0mx23r7b87sgcfi85yrjx1-python3.13-torch-2.10.0/lib/python3.13/site-packages/torch/lib
```

I'm not sure what the next steps would be to fix that build error though.
