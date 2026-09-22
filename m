From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] nodejs_26: 26.9.0 -> 26.10.0
Date: Tue, 22 Sep 2026 20:12:27 +0000
Message-ID: <565796.c5783391860@nixpkgs.nixlore.dev>
In-Reply-To: <565796@nixpkgs.nixlore.dev>
References: <565796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565796#issuecomment-5783391860
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this broke the build (of at least `nodejs-slim_26`)?

```
[1762/1992] CXX obj/src/node_base.handle_wrap.o
[1763/1992] CXX obj/src/node_base.json_utils.o
[1764/1992] LINK mksnapshot
FAILED: [code=1] mksnapshot
g++ -pthread -rdynamic -m64 -o mksnapshot -Wl,--start-group obj/deps/v8/src/snapshot/mksnapshot.builtins-effects-dummy.o obj/deps/v8/src/snapshot/embedded/mksnapshot.embedded-empty.o obj/deps/v8/src/snapshot/embedded/mksnapshot.embedded-file-writer.o obj/deps/v8/src/snapshot/embedded/mksnapshot.platform-embedded-file-writer-aix.o obj/deps/v8/src/snapshot/embedded/mksnapshot.platform-embedded-file-writer-base.o obj/deps/v8/src/snapshot/embedded/mksnapshot.platform-embedded-file-writer-generic.o obj/deps/v8/src/snapshot/embedded/mksnapshot.platform-embedded-file-writer-mac.o obj/deps/v8/src/snapshot/embedded/mksnapshot.platform-embedded-file-writer-win.o obj/deps/v8/src/snapshot/embedded/mksnapshot.platform-embedded-file-writer-zos.o obj/deps/v8/src/snapshot/mksnapshot.mksnapshot.o obj/deps/v8/src/snapshot/mksnapshot.snapshot-empty.o obj/deps/v8/src/snapshot/mksnapshot.static-roots-gen.o obj/tools/v8_gypfiles/libv8_base_without_compiler.a obj/tools/v8_gypfiles/libv8_init.a obj/tools/v8_gypfiles/libv8_libbase.a obj/tools/v8_gypfiles/libv8_libplatform.a obj/tools/v8_gypfiles/libabseil.a obj/tools/v8_gypfiles/libhighway.a obj/tools/v8_gypfiles/libv8_zlib.a obj/tools/v8_gypfiles/libv8_compiler.a obj/tools/v8_gypfiles/libv8_initializers.a  -L/nix/store/hl2rmyygyyfzfmhw3ms08xhj07pqglzi-zlib-1.3.2/lib -lz -L/nix/store/1vkqdddmbc7p359jwgm5rrr63pmj76na-llhttp-9.4.3/lib -lllhttp -L/nix/store/qfnlvf0wmz5hl344ic87ms47nhv0sxha-libuv-1.52.1/lib -luv -L/nix/store/my04z74ncrnaa73665whjzrz9brpw9qa-ada-3.4.4/lib -lada -L/nix/store/m924ibadvnkhjf4i3h2qsrbsyrz7lgn5-simdjson-4.6.4/lib -lsimdjson -L/nix/store/bbi9d684vbj2qikjnxx8969c35gpaznh-simdutf-9.0.0/lib -lsimdutf -L/nix/store/jf2fy2llfjgac6c7f3f195vrswxv4m57-brotli-1.2.0-lib/lib -lbrotlidec -lbrotlienc -L/nix/store/zmwd5lmjdsq8xspacr634plfzccdhikm-c-ares-1.34.8/lib -lcares -L/nix/store/rfj4xmjh1amq6ma84w42hhs30z34q8d2-gtest-1.17.0/lib -lgtest -L/nix/store/dg5a6vhd21kp6zx7ljwmb3nbghgrj9nx-hdrhistogram_c-0.11.9/lib -lhdr_histogram -L/nix/store/121mrmapcda5dp65m8a6z51dhrx8gmbs-merve-1.2.2/lib -lmerve -L/nix/store/12qr1m07ap7inh3srj1d8jfl8xqd2xcf-nbytes-0.1.4/lib -lnbytes -L/nix/store/pq045nk37wd7y4slqbdx7ksdp2qlsxnd-nghttp2-1.69.0-lib/lib -lnghttp2 -L/nix/store/fwq2bxky5459hkm18y03p0s5h5b4hh4n-nghttp3-1.15.0/lib -lnghttp3 -L/nix/store/61l1s0l62m865rixfj03gx789y161wad-ngtcp2-1.22.1/lib -lngtcp2 -L/nix/store/q0xlxsxfp5zb25yr8d0m22zi0mlzi17l-lief-0.17.0/lib -lLIEF -L/nix/store/qd367b0dq2r8xc27m84pj1fqhispmciw-sqlite-3.51.2/lib -lsqlite3 -L/nix/store/aasq42p6nsqq9g7l9fbz8h9f0jq4ffyx-libffi-3.8.0/lib -lffi -L/nix/store/y0y7s6rq6pbrcgq1ck7mn5yss0ak8b90-temporal_capi-0.2.4/lib -ltemporal_capi -L/nix/store/55m9xi6q1mxb0l5yi1mbn4acd4yasxvs-uvwasi-0.0.23/lib -luvwasi -L/nix/store/y5xhanv1fmrkwslgz41nwnvajmvs17hj-zstd-1.5.7/lib -lzstd -L/nix/store/7fr737xfi9qw3fzvdsqmnbqid56knndp-openssl-3.6.4/lib -lcrypto -lssl -L/nix/store/m4pvzqqffif384qr5g565r6yl2kynzqz-icu4c-78.3/lib -L/nix/store/m8rcx36mx6dspypwwqzaj0p23am81sgw-icu4c-78.3-dev/lib -licui18n -licuuc -ldl -lrt -Wl,--end-group
/nix/store/bikkd0jwr8jkd3r6r5mcr28fm17yvb0z-binutils-2.46/bin/ld.bfd: obj/tools/v8_gypfiles/../../deps/v8/src/builtins/v8_base_without_compiler.builtins-typed-array.o: in function `v8::internal::Builtin_Uint8ArrayPrototypeToBase64(int, unsigned long*, v8::internal::Isolate*)':
builtins-typed-array.cc:(.text._ZN2v88internal35Builtin_Uint8ArrayPrototypeToBase64EiPmPNS0_7IsolateE+0x5b3): undefined reference to `simdutf::atomic_binary_to_base64(char const*, unsigned long, char*, simdutf::base64_options)'
/nix/store/bikkd0jwr8jkd3r6r5mcr28fm17yvb0z-binutils-2.46/bin/ld.bfd: obj/tools/v8_gypfiles/../../deps/v8/src/builtins/v8_base_without_compiler.builtins-typed-array.o: in function `v8::internal::Builtin_Uint8ArrayPrototypeSetFromBase64(int, unsigned long*, v8::internal::Isolate*)':
builtins-typed-array.cc:(.text._ZN2v88internal40Builtin_Uint8ArrayPrototypeSetFromBase64EiPmPNS0_7IsolateE+0x68f): undefined reference to `simdutf::atomic_base64_to_binary_safe(char16_t const*, unsigned long, char*, unsigned long&, simdutf::base64_options, simdutf::last_chunk_handling_options, bool)'
/nix/store/bikkd0jwr8jkd3r6r5mcr28fm17yvb0z-binutils-2.46/bin/ld.bfd: builtins-typed-array.cc:(.text._ZN2v88internal40Builtin_Uint8ArrayPrototypeSetFromBase64EiPmPNS0_7IsolateE+0x77d): undefined reference to `simdutf::atomic_base64_to_binary_safe(char const*, unsigned long, char*, unsigned long&, simdutf::base64_options, simdutf::last_chunk_handling_options, bool)'
collect2: error: ld returned 1 exit status
[1765/1992] CXX obj/src/node_base.heap_utils.o
[1766/1992] CXX obj/src/node_base.js_stream.o
[1767/1992] CXX obj/src/node_base.histogram.o
[1768/1992] CXX obj/src/node_base.js_udp_wrap.o
[1769/1992] CXX obj/src/node_base.js_native_api_v8.o
[1770/1992] CXX obj/src/node_base.module_wrap.o
[1771/1992] CXX obj/src/node_base.env.o
ninja: build stopped: subcommand failed.
make: *** [Makefile:161: node] Error 1
```
[nodejs build log.txt](https://github.com/user-attachments/files/32535544/nodejs.build.log.txt)
