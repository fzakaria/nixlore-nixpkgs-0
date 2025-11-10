From: "vkryachko" <vkryachko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firecracker: fix firecracker static build.
Date: Mon, 10 Nov 2025 16:27:46 +0000
Message-ID: <460374.c3512690376@nixpkgs.nixlore.dev>
In-Reply-To: <460374@nixpkgs.nixlore.dev>
References: <460374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460374#issuecomment-3512690376
X-GitHub-Login: vkryachko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> still not good:
>
> ```
> error: linking with `/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/cc` failed: exit status: 1
>   |
>   = note:  "/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/cc" "-m64" "/build/rustccRGJo9/symbols.o" "<2 object files omitted>" "-Wl,--as-needed" "-Wl,-Bstatic" "/build/source/build/cargo_target/release/deps/{libseccompiler-6ca8122dd71a075a.rlib,libserde_json-331043b4b29d5e6c.rlib,libmemchr-8c9a59cfccde92dd.rlib,libitoa-44b7febb1e81ee28.rlib,libryu-6778f38040dcf63d.rlib,liblibc-58e9e589f94beaf5.rlib,libthiserror-433e70172cb2f429.rlib,libzerocopy-48c7905de9c22a2e.rlib,libbincode-91548565abeb418f.rlib,libunty-9668809b61911008.rlib,libserde-7a0bebb4955c1347.rlib}.rlib" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,libcfg_if-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib" "-Wl,-Bdynamic" "-lseccomp" "-lgcc_s" "-lutil" "-lrt" "-lpthread" "-lm" "-ldl" "-lc" "-L" "/build/rustccRGJo9/raw-dylibs" "-Wl,--eh-frame-hdr" "-Wl,-z,noexecstack" "-L" "/usr/local/lib" "-L" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib" "-o" "/build/source/build/cargo_target/release/build/firecracker-8aa2fd95e66aa16c/build_script_build-8aa2fd95e66aa16c" "-Wl,--gc-sections" "-pie" "-Wl,-z,relro,-z,now" "-nodefaultlibs" "/build/source/build/cargo_target/release/build/firecracker-8aa2fd95e66aa16c/build_script_build_audit_data.o" "-Wl,--undefined=AUDITABLE_VERSION_INFO"
>   = note: some arguments are omitted. use `--verbose` to show all linker arguments
>   = note: /nix/store/416ykpc2bksb90sd1ia8cybxb3p83mrd-binutils-2.44/bin/ld: cannot find -lseccomp: No such file or directory
>           collect2: error: ld returned 1 exit status
> ```
Yep, that's exactly the issue I would like help with. See PR description. Even though seccomp is a dependency, ld can't find it for whatever reason, thanks
