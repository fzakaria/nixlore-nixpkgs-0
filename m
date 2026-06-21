From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopher64: 1.0.17 -> 1.1.20
Date: Sun, 21 Jun 2026 13:59:00 +0000
Message-ID: <533592.c4762205206@nixpkgs.nixlore.dev>
In-Reply-To: <533592@nixpkgs.nixlore.dev>
References: <533592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533592#issuecomment-4762205206
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you don't apply `volk-linking-order.patch`, then you'll see errors like this:
```
error: linking with `/nix/store/788mx070y81zjlg5ipcl0cra3afviw9k-gcc-wrapper-15.2.0/bin/cc` failed: exit status: 1
  |
  = note:  "/nix/store/788mx070y81zjlg5ipcl0cra3afviw9k-gcc-wrapper-15.2.0/bin/cc" "-m64" "<1834 object files omitted>" "-Wl,--as-needed" "-Wl,-Bstatic" "-lvolk" "-lparallel-rdp" "-Wl,-Bdynamic" "-lstdc++" "-Wl,-Bstatic" "-lretroachievements" "/build/source/target/x86_64-unknown-linux-gnu/release/deps/rustcrLpdXO/{libaws_lc_sys-7436eefd5ad18c2b,liblibmimalloc_sys-571838b91a12f439,libskia_bindings-d193818a78d61371}.rlib" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib/libcompiler_builtins-*.rlib" "-Wl,-Bdynamic" "-lSDL3_ttf" "-lzstd" "-lSDL3" "-lstdc++" "-lfontconfig" "-lfreetype" "-ldl" "-lfontconfig" "-lfreetype" "-ldl" "-lgcc_s" "-lutil" "-lrt" "-lpthread" "-lm" "-ldl" "-lc" "-L" "/build/source/target/x86_64-unknown-linux-gnu/release/deps/rustcrLpdXO/raw-dylibs" "-Wl,--eh-frame-hdr" "-Wl,-z,noexecstack" "-L" "/build/source/target/x86_64-unknown-linux-gnu/release/build/gopher64-c1b6a396225f9120/out" "-L" "/build/source/target/x86_64-unknown-linux-gnu/release/build/libmimalloc-sys-72fafc61e7dc0ed9/out" "-L" "/build/source/target/x86_64-unknown-linux-gnu/release/build/aws-lc-sys-d2a3d78296207e33/out" "-L" "/build/source/target/x86_64-unknown-linux-gnu/release/build/skia-bindings-17e490eae955d355/out/skia" "-L" "/nix/store/48krja1dqwpsa0i3yw9v47hbcxn7agrh-fontconfig-2.17.1-lib/lib" "-L" "/nix/store/a9n3345hndg2z6iwbi7m59gvkwcd264j-freetype-2.14.2/lib" "-L" "/nix/store/gd74vdpqzq0qmmikvmrf3r3kghhhnf50-zstd-1.5.7/lib" "-L" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib" "-o" "/build/source/target/x86_64-unknown-linux-gnu/release/deps/gopher64-ab9cde9b2cab83de" "-Wl,--gc-sections" "-pie" "-Wl,-z,relro,-z,now" "-Wl,-O1" "-nodefaultlibs" "/build/source/target/x86_64-unknown-linux-gnu/release/deps/gopher64_audit_data.o" "-Wl,--undefined=AUDITABLE_VERSION_INFO"
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: /nix/store/s2946bl9ciwzhafd66jhansrmxq9xhqm-binutils-2.46/bin/ld.bfd: /build/source/target/x86_64-unknown-linux-gnu/release/build/gopher64-c1b6a396225f9120/out/libparallel-rdp.a(749f916d91d84692-command_buffer.o): in function `Vulkan::CommandBuffer::begin_region(char const*, float const*)':
          command_buffer.cpp:(.text._ZN6Vulkan13CommandBuffer12begin_regionEPKcPKf+0x26): undefined reference to `vkCmdBeginDebugUtilsLabelEXT'
          ...
          collect2: error: ld returned 1 exit status
          
  = note: some `extern` functions couldn't be found; some native libraries may need to be installed or have their path specified
  = note: use the `-l` flag to specify native libraries to link
  = note: use the `cargo:rustc-link-lib` directive to specify the native libraries to link with Cargo (see https://doc.rust-lang.org/cargo/reference/build-scripts.html#rustc-link-lib)

error: could not compile `gopher64` (bin "gopher64") due to 1 previous error
```
Which contains `"-lvolk" "-lparallel-rdp" "-lretroachievements"` (in this order), so I thought maybe it's related to how these dependencies are specified in `build.rs`:

https://github.com/gopher64/gopher64/blob/v1.1.20/build.rs#L158-L160

As these lines seems to be the ones that actually compiles the code, so I tried to swap the lines.

I don't know much about build.rs so I'm not sure how `build.rs` know to link to volk_build .  But it works so I didn't bother digging further.
