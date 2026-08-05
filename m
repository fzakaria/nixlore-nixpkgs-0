From: "iam-TJ" <iam-TJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "linux: add MODULE_DECOMPRESS to common-config.nix"
Date: Wed, 05 Aug 2026 05:57:26 +0000
Message-ID: <549398.c5188130236@nixpkgs.nixlore.dev>
In-Reply-To: <549398@nixpkgs.nixlore.dev>
References: <549398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549398#issuecomment-5188130236
X-GitHub-Login: iam-TJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be specific, in kernel we do hard-coded command-line in `scripts/Makefile.modinst` and `scripts/Makefile.lib` by setting `cmd_xz`:
```
quiet_cmd_xz = XZ      $@
      cmd_xz = $(XZ) --check=crc32 --lzma2=dict=1MiB -f $<
```
`xz` without options (set either on command-line or via `XZ_OPT` environment variable), defaults to `--check=crc64 --lzma2=dict=8MiB`

Therefore for a kernel using `CONFIG_MODULE_COMPRESS_XZ` the userspace kmod tools (`insmod`/`modprobe`) will delegate decompression to the in-kernel embedded xz decompressor when `/sys/module/compression` is `xz` and the `finit_module` syscall is available.

This will result in the module failing to load with the report  `decompression failed with status 6`  ( that is `XZ_OPTIONS_ERROR` )
