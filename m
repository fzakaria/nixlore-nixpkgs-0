From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: support openVINO backend
Date: Mon, 18 May 2026 09:08:12 +0000
Message-ID: <515886.c4476103137@nixpkgs.nixlore.dev>
In-Reply-To: <515886@nixpkgs.nixlore.dev>
References: <515886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515886#issuecomment-4476103137
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i just tested this PR on my core ultra 7 155H laptop and the cpu backend segfaults (GPU/NPU don't even get found)
```
Loading model... //build/source/ggml/src/ggml-backend.cpp:898: pre-allocated tensor (cache_r_l0 (view) (copy of )) in a buffer (OPENVINO0) that cannot run the operation (CPY)
/nix/store/x07bhwfpk2dn0wnk5bxxdpnwkdw60nws-llama-cpp-8983/lib/libggml-base.so.0(+0x1979a) [0x7a833a83779a]
/nix/store/x07bhwfpk2dn0wnk5bxxdpnwkdw60nws-llama-cpp-8983/lib/libggml-base.so.0(ggml_print_backtrace+0x204) [0x7a833a837c64]
/nix/store/x07bhwfpk2dn0wnk5bxxdpnwkdw60nws-llama-cpp-8983/lib/libggml-base.so.0(ggml_abort+0x159) [0x7a833a837e39]
/nix/store/x07bhwfpk2dn0wnk5bxxdpnwkdw60nws-llama-cpp-8983/lib/libggml-base.so.0(+0x33c88) [0x7a833a851c88]
/nix/store/x07bhwfpk2dn0wnk5bxxdpnwkdw60nws-llama-cpp-8983/lib/libggml-base.so.0(ggml_backend_sched_split_graph+0xd0c) [0x7a833a853dcc]
/nix/store/x07bhwfpk2dn0wnk5bxxdpnwkdw60nws-llama-cpp-8983/lib/libllama.so.0(_ZN13llama_context13graph_reserveEjjjPK22llama_memory_context_ibPm+0x637) [0x7a833aab6c87]
/nix/store/x07bhwfpk2dn0wnk5bxxdpnwkdw60nws-llama-cpp-8983/lib/libllama.so.0(_ZN13llama_context13sched_reserveEv+0xa78) [0x7a833aab8728]
/nix/store/x07bhwfpk2dn0wnk5bxxdpnwkdw60nws-llama-cpp-8983/lib/libllama.so.0(_ZN13llama_contextC2ERK11llama_model20llama_context_params+0xa1d) [0x7a833aabad6d]
/nix/store/x07bhwfpk2dn0wnk5bxxdpnwkdw60nws-llama-cpp-8983/lib/libllama.so.0(llama_init_from_model+0x128) [0x7a833aabbae8]
/nix/store/x07bhwfpk2dn0wnk5bxxdpnwkdw60nws-llama-cpp-8983/lib/libllama-common.so.0(+0x23bb0d) [0x7a833b23bb0d]
/nix/store/x07bhwfpk2dn0wnk5bxxdpnwkdw60nws-llama-cpp-8983/lib/libllama-common.so.0(+0x23c982) [0x7a833b23c982]
/nix/store/x07bhwfpk2dn0wnk5bxxdpnwkdw60nws-llama-cpp-8983/lib/libllama-common.so.0(_Z17common_fit_paramsPKcP18llama_model_paramsP20llama_context_paramsPfP32llama_model_tensor_buft_overridePmj14ggml_log_level+0x50) [0x7a833b241170]
/nix/store/x07bhwfpk2dn0wnk5bxxdpnwkdw60nws-llama-cpp-8983/lib/libllama-common.so.0(_ZN18common_init_resultC2ER13common_params+0xd6) [0x7a833b20ddf6]
/nix/store/x07bhwfpk2dn0wnk5bxxdpnwkdw60nws-llama-cpp-8983/lib/libllama-common.so.0(_Z23common_init_from_paramsR13common_params+0x3f) [0x7a833b21103f]
/home/zimward/gits/nixpkgs/result/bin/llama(+0x125dba) [0x59c40d3a7dba]
/home/zimward/gits/nixpkgs/result/bin/llama(+0x540e8) [0x59c40d2d60e8]
/nix/store/fjkx1l5cnskzrqacf08z7i8z17256w0j-glibc-2.42-61/lib/libc.so.6(+0x2b285) [0x7a833a02b285]
/nix/store/fjkx1l5cnskzrqacf08z7i8z17256w0j-glibc-2.42-61/lib/libc.so.6(__libc_start_main+0x88) [0x7a833a02b338]
/home/zimward/gits/nixpkgs/result/bin/llama(+0x55fa5) [0x59c40d2d7fa5]
```
i may look into it a bit more in the coming weeks, but i wont make any promises.
last time i managed to get llama built with openVINO the output of most models apart from a few validated ones was also total gibberish, but maybe that changed in the past 3 months.
