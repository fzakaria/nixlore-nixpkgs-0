From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pynitrokey: 0.10.0 -> 0.11.1
Date: Wed, 22 Oct 2025 00:18:48 +0000
Message-ID: <454364.r3363154077@nixpkgs.nixlore.dev>
In-Reply-To: <454364@nixpkgs.nixlore.dev>
References: <454364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454364#pullrequestreview-3363154077
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with a Nitrokey 3. I suggest to merge despite the one package failure, because pynitrokey seems more important to me than the firmware pkg, which hopefully can be fixed separately.

Closes #438287 .

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 454364`
Commit: `5902b308bc71883a3c1464177cd070060af3fc62`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nitrokey-fido2-firmware

  :white_check_mark: 4 packages built:

- pynitrokey (python313Packages.pynitrokey)
- pynitrokey.dist (python313Packages.pynitrokey.dist)
- python312Packages.pynitrokey
- python312Packages.pynitrokey.dist

---

Error logs: `x86_64-linux`

nitrokey-fido2-firmware
<pre>src/memory_layout.h:16:2: warning: #warning Setting pages to 128 [-Wcpp]
writer.c:(.text._write_r+0x10): warning: _write is not implemented and will always fail

grep -F '#warning' build-*.log | grep -v "warning:" | sort -u
   13 | #warning "Using production bootloader key"
   16 | #warning Setting pages to 128
   22 | #warning "Selecting prod bootloader key for pages==128"
   48 |           #warning "ROP==2 enabled"

mkdir -p release/
rm release/*
rm: cannot remove 'release/*': No such file or directory
make: [Makefile:95: release-buildv] Error 1 (ignored)
nitropy fido2 util mergehex --attestation-key "8611a1acd28d9dd41fbb5047c030818d5d4d7328baf87bf8141f70d396f2ae14" --attestation-cert "../../keys/attestation/device_cert.der" --lock --pages 128 solo.hex bootloader.hex all.hex
Command line tool to interact with Nitrokey devices 0.11.1
Usage: nitropy fido2 util [OPTIONS] COMMAND [ARGS]...
Try 'nitropy fido2 util -h' for help.

Error: No such command 'mergehex'.
make: *** [Makefile:96: release-buildv] Error 2</pre>

Reviewed-by: panicgh <panicgh@users.noreply.github.com>
