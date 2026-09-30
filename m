From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: 26.06 -> 26.09
Date: Wed, 30 Sep 2026 08:25:23 +0000
Message-ID: <566767.c5907244123@nixpkgs.nixlore.dev>
In-Reply-To: <566767@nixpkgs.nixlore.dev>
References: <566767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566767#issuecomment-5907244123
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the gcc bump is not harmless

the build works for my vp4670

```shell
nix build 'git+https://codeberg.org/mateidibu/coreboot-flake?ref=refs/heads/nix-flake-update-01a0f15c-7136-79fa-8525-3b9e02c0fbd2&rev=7aaa43b0d30a66df5058f3b9015db4c459017fe2#vp4670'
```

and the t440p, but it fails for @JohnAZoidberg's marigold, sakura and sunflower with the same error:


```text
######################################################Build report can be found at /build/source/payloads/external/edk2/workspace/Build/UefiPayloadPkgX64/UEFIPAYLOAD.txt

- Done -
Build end time: 08:14:05, Sep.30 2026
Build total time: 00:01:33

Success!
Created CBFS (capacity = 5324644 bytes)
Created CBFS (capacity = 5234532 bytes)
Created CBFS (capacity = 5234532 bytes)
    BOOTBLOCK
    CBFS       cbfs_master_header
    CBFS       cpu_microcode_blob.bin
    CBFS       intel_fit
    CBFS       fallback/romstage
    CBFS       fallback/ramstage
    CBFS       config
    CBFS       revision
    CBFS       build_info
    CBFS       fallback/dsdt.aml
    CBFS       fspm.bin
    CBFS       fsps.bin
    CBFS       vbt.bin
    CBFS       fallback/postcar
    CBFS       fallback/payload
    CBFS       fallback/verstage
    CBFS       cpu_microcode_blob.bin
    CBFS       fallback/romstage
    CBFS       fallback/ramstage
    CBFS       config
    CBFS       revision
    CBFS       build_info
    CBFS       fallback/dsdt.aml
    CBFS       fspm.bin
    CBFS       fsps.bin
    CBFS       vbt.bin
    CBFS       fallback/postcar
    CBFS       fallback/payload
    CBFS       cpu_microcode_blob.bin
    CBFS       fallback/romstage
    CBFS       fallback/ramstage
    CBFS       config
    CBFS       revision
    CBFS       build_info
    CBFS       fallback/dsdt.aml
    CBFS       fspm.bin
    CBFS       fsps.bin
    CBFS       vbt.bin
    CBFS       fallback/postcar
    CBFS       fallback/payload
INFO: Performing operation on 'COREBOOT' region...
    UPDATE-FIT set FIT pointer to table
COREBOOT,FW_MAIN_A,FW_MAIN_B    UPDATE-FIT Microcode
    CBFS       coreboot.rom

    FIT table:
    Index  Type                 Addr             Size    
         0 Microcode            0xffaec130      0x00000000
         1 Microcode            0xffb0e930      0x00000000
         2 Microcode            0xffb30130      0x00000000

    CBFSLAYOUT  coreboot.rom

This image contains the following sections that can be manipulated with this tool:

'SI_DESC' (size 16384, offset 0)
'SI_ME' (size 10371072, offset 16384)
'SI_DEVICEEXP2' (size 6389760, offset 10387456)
'PD1' (preserve, size 262144, offset 16777216)
'PD2' (preserve, size 262144, offset 17039360)
'RW_FACTORY' (preserve, size 16384, offset 17301504)
'RW_UNUSED' (size 28672, offset 17317888)
'RW_SPD_CACHE' (preserve, size 20480, offset 17346560)
'RW_MRC_CACHE' (size 65536, offset 17367040)
'SMMSTORE' (preserve, size 262144, offset 17432576)
'RW_ELOG' (preserve, size 4096, offset 17694720)
'RW_NVRAM' (preserve, size 8192, offset 17698816)
'SHARED_DATA' (size 8192, offset 17707008)
'VBLOCK_DEV' (size 8192, offset 17715200)
'VBLOCK_A' (size 8192, offset 17723392)
'FW_MAIN_A' (CBFS, size 5234560, offset 17731584)
'RW_FWID_A' (size 128, offset 22966144)
'VBLOCK_B' (size 8192, offset 22966272)
'FW_MAIN_B' (CBFS, size 5234560, offset 22974464)
'RW_FWID_B' (size 128, offset 28209024)
'RO_FRID' (size 128, offset 28213248)
'GBB' (size 16384, offset 28213376)
'COREBOOT' (CBFS, size 5324672, offset 28229760)

It is possible to perform either the write action or the CBFS add/remove actions on every section listed above.
To see the image's read-only sections as well, rerun with the -w option.
    CBFSPRINT  coreboot.rom

    MAKE       /build/source/vboot_lib/futility/futility
vboot SHA256 built with tight loops (slower, smaller code size)
    CC            futility/futility.o
    CC            futility/cmd_create.o
    CC            futility/cmd_dump_fmap.o
    CC            futility/cmd_dump_kernel_config.o
    CC            futility/cmd_flash_util.o
    CC            futility/cmd_gbb_utility.o
    CC            futility/cmd_gscvd.o
    CC            futility/cmd_load_fmap.o
    CC            futility/cmd_pcr.o
    CC            futility/cmd_read.o
    CC            futility/cmd_show.o
    CC            futility/cmd_sign.o
    CC            futility/cmd_update.o
    CC            futility/cmd_vbutil_firmware.o
    CC            futility/cmd_vbutil_kernel.o
    CC            futility/cmd_vbutil_key.o
    CC            futility/cmd_vbutil_keyblock.o
    CC            futility/file_type_bios.o
    CC            futility/file_type.o
    CC            futility/file_type_rwsig.o
    CC            futility/file_type_usbpd1.o
    CC            futility/flash_helpers.o
    CC            futility/gscvd.o
    CC            futility/platform_csme.o
    CC            futility/misc.o
    CC            futility/vb1_helper.o
    CC            futility/vb2_helper.o
    GEN           gen/futility_cmds.c
    CC            host/lib/file_keys.o
    CC            host/lib/host_common.o
    CC            host/lib/host_key2.o
    CC            host/lib/host_keyblock.o
    CC            host/lib/host_signature.o
    CC            host/lib/host_signature2.o
    CC            host/lib/signature_digest.o
    CC            host/lib/util_misc.o
    CC            host/lib21/host_common.o
futility/cmd_dump_fmap.c: In function 'normal_fmap':
futility/cmd_dump_fmap.c:69:35: error: initialization discards 'const' qualifier from pointer target type [-Werror=discarded-qualifiers]
   69 |                         char *f = strchr(a, ':');
      |                                   ^~~~~~
    CC            host/lib21/host_key.o
    CC            host/lib21/host_signature.o
    CC            host/lib/host_p11.o
    CC            firmware/2lib/2api.o
    CC            firmware/2lib/2auxfw_sync.o
    CC            firmware/2lib/2ec_sync.o
    CC            firmware/2lib/2firmware.o
    CC            firmware/2lib/2gbb.o
    CC            firmware/2lib/2kernel.o
    CC            firmware/2lib/2load_kernel.o
    CC            firmware/2lib/2misc.o
    CC            firmware/2lib/2packed_key.o
host/lib/host_key2.c: In function 'vb2_read_private_key':
host/lib/host_key2.c:117:23: error: initialization discards 'const' qualifier from pointer target type [-Werror=discarded-qualifiers]
  117 |         char *colon = strchr(key_info, ':');
      |                       ^~~~~~
    CC            firmware/2lib/2secdata_firmware.o
    CC            firmware/2lib/2secdata_fwmp.o
    CC            firmware/2lib/2secdata_kernel.o
    CC            firmware/2lib/2tpm_bootmode.o
    CC            firmware/lib/cgptlib/cgptlib.o
    CC            firmware/lib20/api_kernel.o
    CC            firmware/stub/vboot_api_stub_stream.o
    CC            gen/futility_cmds.o
At top level:
cc1: note: unrecognized command-line option '-Wno-unknown-warning' may have been intended to silence earlier diagnostics
cc1: all warnings being treated as errors
make[1]: *** [Makefile:1307: /build/source/build/util/vboot_lib/host/lib/host_key2.o] Error 1
make[1]: *** Waiting for unfinished jobs....
At top level:
cc1: note: unrecognized command-line option '-Wno-unknown-warning' may have been intended to silence earlier diagnostics
cc1: all warnings being treated as errors
make[1]: *** [Makefile:1307: /build/source/build/util/vboot_lib/futility/cmd_dump_fmap.o] Error 1
make: *** [util/futility/Makefile.mk:10: /build/source/build/util/vboot_lib/futility/futility] Error 2
```
