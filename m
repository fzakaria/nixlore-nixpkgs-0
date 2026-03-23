From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Mon, 23 Mar 2026 04:15:04 +0000
Message-ID: <494583.rc2972740593@nixpkgs.nixlore.dev>
In-Reply-To: <494583.rc2972440161@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev> <494583.rc2972440161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#discussion_r2972740593
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/scope.nix b/pkgs/by-name/ce/ceph/scope.nix
> @@ -0,0 +1,27 @@
> +{ lib, pkgs }:
> +
> +lib.makeScope pkgs.newScope (self: {

The cross-compilation failed, but I'm not sure if this is the cause:

Logs
```
-- Found OpenLDAP: /nix/store/x4rrs8ccznavf206xviwfgrmhgfnz9gx-openldap-aarch64-unknown-linux-gnu-2.6.9-dev/include
-- Found FUSE: /nix/store/8s9ffc5rsnawm1lkqx657k81h0nx1swv-fuse-aarch64-unknown-linux-gnu-2.9.9/lib/libfuse.so (found version "2.9")
-- Could NOT find xfs (missing: XFS_INCLUDE_DIR)
-- Found aio: /nix/store/5cgx933f2izfb9wl3gg9h2882l6g7slx-libaio-aarch64-unknown-linux-gnu-0.3.113/lib/libaio.so
-- Checking for one of the modules 'libcryptsetup'
-- Found libcryptsetup: /nix/store/i5li0h3mmp4xjmg19yw7ab83244ky4xl-cryptsetup-aarch64-unknown-linux-gnu-2.8.4-dev/include (found suitable version "2.8.4", minimum required is "2.0.5")
-- Checking for one of the modules 'libnbd'
-- Found libnbd: /nix/store/pqpgwlx31ad69rjndwpar7sv5jiwc1lx-libnbd-aarch64-unknown-linux-gnu-1.22.5/include (found suitable version "1.22.5", minimum required is "1.0")
-- Found uring: /nix/store/hcp5pphbyvgi28wi2vjwxaldba1b0b05-liburing-aarch64-unknown-linux-gnu-2.14/lib/liburing.so
-- Found SQLite3: /nix/store/k8ks3xcwk2rx4snd753czr5vpml4nklh-sqlite-aarch64-unknown-linux-gnu-3.51.2/lib/libsqlite3.so
-- Found snappy: /nix/store/5i9vccmprj05d1qrg8bcri3g4bcalarc-snappy-aarch64-unknown-linux-gnu-1.2.2/lib/libsnappy.so
-- Found LZ4: /nix/store/gcqwbzvrvzf6b53b8ykqv68n7hik4m9s-lz4-aarch64-unknown-linux-gnu-1.10.0-lib/lib/liblz4.so (found suitable version "1.10.0", minimum required is "1.7")
-- Could NOT find gperftools (missing: GPERFTOOLS_INCLUDE_DIR) (Required is at least version "2.6.2")
-- Found JeMalloc: /nix/store/0bpg7zicdxwwzy8m0r9041hn9ijf9hfk-jemalloc-aarch64-unknown-linux-gnu-5.3.0-unstable-2025-09-12/lib/libjemalloc.so
-- allocator selected: jemalloc
-- Found CURL: /nix/store/1gs3p5c67mib3mblj7f1a0i4b4n4a2d2-curl-aarch64-unknown-linux-gnu-8.18.0/lib/libcurl.so (found suitable version "8.18.0", minimum required is "7.32")
-- Found OpenSSL: /nix/store/rv44wkh2mbz66sl68nigh7rlpxxd2v0s-openssl-aarch64-unknown-linux-gnu-3.6.1/lib/libcrypto.so (found version "3.6.1")
-- Found EXPAT: /nix/store/rrss2k6cd0rqs76xdq74ihsiyycnf8g4-expat-aarch64-unknown-linux-gnu-2.7.4/lib/libexpat.so (found version "2.7.4")
-- Found OATH: /nix/store/fmaanrm49mz247i9j3zdykfsqz90aj0d-oath-toolkit-aarch64-unknown-linux-gnu-2.6.14/lib/liboath.so
CMake Warning at CMakeLists.txt:555 (message):
  unable to run curl-config; rgw cannot make ssl requests to external systems
  reliably


CMake Warning at CMakeLists.txt:574 (message):
  message from objdump: sh: line 1: objdump: command not found



CMake Warning at CMakeLists.txt:588 (message):
  message from objdump: sh: line 1: objdump: command not found



-- ssl soname:
-- crypto soname:
-- Found Python3: /nix/store/wy74x1d7rafj4bnhy2bbmpypyr1nvj2a-python3-aarch64-unknown-linux-gnu-3.12.13-env/bin/python3.12 (found suitable exact version "3.12.13") found components: Interpreter Development Development.Module Development.Embed
-- Found ZLIB: /nix/store/r8pr6lhnd9qzspnjjnyq14y90al1w5lw-zlib-aarch64-unknown-linux-gnu-1.3.2/lib/libz.so (found version "1.3.2")
-- Found LTTngUST: /nix/store/znlxjpx3f6z16w694z7ycrf603c6f86c-lttng-ust-aarch64-unknown-linux-gnu-2.14.0/lib/liblttng-ust.so;dl (found version "2.4.0")
CMake Error at CMakeLists.txt:641 (message):
  Can't find lttng-gen-tp.


-- Configuring incomplete, errors occurred!
```
