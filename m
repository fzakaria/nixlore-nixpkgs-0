From: "knightpp" <knightpp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espup: port rustup/0001-dynamically-patchelf-binaries.patch
Date: Sun, 11 Jan 2026 14:37:35 +0000
Message-ID: <477552.c3734652498@nixpkgs.nixlore.dev>
In-Reply-To: <477552@nixpkgs.nixlore.dev>
References: <477552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477552#issuecomment-3734652498
X-GitHub-Login: knightpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ozwaldorf do you have stub-ld? It does not work on my machine
```
$ cargo b
   Compiling my-esp-project v0.1.0 (/tmp/tmp.Ltum5MiH3p/my-esp-project)
error: linking with `xtensa-esp32s3-elf-gcc` failed: exit status: 127
  |
  = note:  "xtensa-esp32s3-elf-gcc" "/tmp/nix-shell-151995-629777802/rustcMf2SR3/symbols.o" "<1 object files omitted>" "-Wl,--as-needed" "-Wl,-Bstatic" "/tmp/tmp.Ltum5MiH3p/my-esp-project/target/xtensa-esp32s3-none-elf/debug/deps/{libesp_bootloader_esp_idf-5bd9ddc649d394e9,libembedded_storage-f04fe15312a544f2,libesp_hal-1edb836cfa098794,libfugit-250946b13e6f0499,libgcd-e21448b744143708,libembassy_futures-382c8ddf2e56cee3,libbytemuck-84ea979d4d7092a5,libembassy_usb_synopsys_otg-b8e6eebbdb1fda00,libembassy_usb_driver-f215dd572ba7710a,libesp_synopsys_usb_otg-32f17b25e71814e1,libral_registers-d1e76a54e9e33d9a,libembedded_hal-ec9728be9827633b,libvoid-e0a545726afe4c43,libnb-25c7a7eb13c1c513,libnb-dadac1e5384a675b,libusb_device-52d21a2e162829d2,libbitfield-e211b0aa6c60af85,libbitflags-04140e245d10a0cc,libesp_config-50436691085bd298,libesp32s3-9694e935f2baf060,libvcell-cf3e6b9c19fcd967,libenumset-aa6083dd8f4ab64d,libstrum-7f06f724a0a11e3d,libportable_atomic-84be76a288578dc1,libembedded_hal_async-20bedf3831aef7b6,libembedded_hal-1dfe4db7173803e2,libxtensa_lx_rt-caa519155b2782c4,libesp_sync-599a0d7efa8c43af,libembassy_sync-21aa57bb10884cf4,libembassy_sync-b757413fa66b27c0,libfutures_util-dcc1e7bb47f61614,libpin_project_lite-8ac40674388e6e31,libfutures_task-4060beea0ac0ab2b,libpin_utils-c051cd5f288c4d82,libfutures_core-f9784c5cc48ade40,libfutures_sink-2e0dde1d7c888755,libembedded_io_async-529817125654530d,libembedded_io-af8677f47ce2833d,libheapless-a786adab2bcb2357,libhash32-9f544f9679ac9553,libbyteorder-fbda87cbdbb27ac3,libxtensa_lx-ef25c134e435e8b5,libcritical_section-5fdea513094b0610,libesp_rom_sys-05728ee68f24ed28,libcfg_if-507b510f9307d5f9,libesp_metadata_generated-82c24c33ad2b21c6,libcore-126e3d09054652d8,libcompiler_builtins-6e016f2476e84cc1}.rlib" "-Wl,-Bdynamic" "-lesp_rom_sys" "-L" "/tmp/nix-shell-151995-629777802/rustcMf2SR3/raw-dylibs" "-Wl,--eh-frame-hdr" "-Wl,-z,noexecstack" "-L" "/tmp/tmp.Ltum5MiH3p/my-esp-project/target/xtensa-esp32s3-none-elf/debug/build/esp-rom-sys-67c38f58d78bb46b/out" "-L" "/tmp/tmp.Ltum5MiH3p/my-esp-project/target/xtensa-esp32s3-none-elf/debug/build/esp-hal-d476ea88d2f4fbf2/out" "-L" "/tmp/tmp.Ltum5MiH3p/my-esp-project/target/xtensa-esp32s3-none-elf/debug/build/esp32s3-1dc3680fb120c3d6/out" "-L" "/tmp/tmp.Ltum5MiH3p/my-esp-project/target/xtensa-esp32s3-none-elf/debug/build/xtensa-lx-rt-5cdd8990f900ed2b/out" "-o" "/tmp/tmp.Ltum5MiH3p/my-esp-project/target/xtensa-esp32s3-none-elf/debug/deps/my_esp_project-7952ea234bcaf372" "-Wl,--gc-sections" "-no-pie" "-nodefaultlibs" "-nostartfiles" "-Wl,--error-handling-script=/tmp/tmp.Ltum5MiH3p/my-esp-project/target/debug/build/my-esp-project-7bbd577e02a5f36d/build-script-build" "-Tlinkall.x"
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: Could not start dynamically linked executable: xtensa-esp32s3-elf-gcc
          NixOS cannot run dynamically linked executables intended for generic
          linux environments out of the box. For more information, see:
          https://nix.dev/permalink/stub-ld


error: could not compile `my-esp-project` (bin "my-esp-project") due to 1 previous error
↕️  3 my-esp-project is 📦 v0.1.0 via 🦀 v1.90.0-nightly via ❄️  impure (shell)
$ ldd (which xtensa-esp32s3-elf-gcc)
        linux-vdso.so.1 (0x00007f10bd2a9000)
        libgcc_s.so.1 => /nix/store/2a3izq4hffdd9r9gb2w6q2ibdc86kss6-xgcc-14.3.0-libgcc/lib/libgcc_s.so.1 (0x00007f10bd273000)
        librt.so.1 => /nix/store/xx7cm72qy2c0643cm1ipngd87aqwkcdp-glibc-2.40-66/lib/librt.so.1 (0x00007f10bd26e000)
        libpthread.so.0 => /nix/store/xx7cm72qy2c0643cm1ipngd87aqwkcdp-glibc-2.40-66/lib/libpthread.so.0 (0x00007f10bd269000)
        libdl.so.2 => /nix/store/xx7cm72qy2c0643cm1ipngd87aqwkcdp-glibc-2.40-66/lib/libdl.so.2 (0x00007f10bcffb000)
        libc.so.6 => /nix/store/xx7cm72qy2c0643cm1ipngd87aqwkcdp-glibc-2.40-66/lib/libc.so.6 (0x00007f10bcc00000)
        /lib64/ld-linux-x86-64.so.2 => /nix/store/xx7cm72qy2c0643cm1ipngd87aqwkcdp-glibc-2.40-66/lib64/ld-linux-x86-64.so.2 (0x00007f10bd2ab000)
```
