From: "starius" <starius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sing-box: set CGO_ENABLED=0
Date: Thu, 22 Jan 2026 20:31:14 +0000
Message-ID: <481234.c3786561807@nixpkgs.nixlore.dev>
In-Reply-To: <481234@nixpkgs.nixlore.dev>
References: <481234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481234#issuecomment-3786561807
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jys1670

I didn't know about the uTLS and NaiveProxy situation. IIUC, the current stable version 1.12 includes only Naive inbound, which is written in pure Go and 1.13 (which is still alpha) will bring CGO based Naive outbound.

I inspected release binaries for https://github.com/SagerNet/sing-box/releases/tag/v1.13.0-beta.7

There are 3 build modes for Linux amd64:

1) [purego](https://github.com/SagerNet/sing-box/releases/download/v1.13.0-beta.7/sing-box-1.13.0-beta.7-linux-amd64.tar.gz): CGO is disabled, binary is dynamically linked to glibc, and the archive ships a `libcronet.so` alongside the binary. The build workflow sets CGO_ENABLED=0 and runs `build-naive extract-lib` for purego. See [build.yml at v1.13.0-beta.7](https://github.com/SagerNet/sing-box/blob/v1.13.0-beta.7/.github/workflows/build.yml#L190-L247). The binary loads `libcronet.so` in runtime as a plugin.

2) [musl](https://github.com/SagerNet/sing-box/releases/download/v1.13.0-beta.7/sing-box-1.13.0-beta.7-linux-amd64-musl.tar.gz): CGO is enabled, the binary is fully static (ldd reports "not a dynamic executable"), and it still has `with_naive_outbound`. Library `cronet` is linked statically into the binary for musl.

3) [glibc](https://github.com/SagerNet/sing-box/releases/download/v1.13.0-beta.7/sing-box-1.13.0-beta.7-linux-amd64-glibc.tar.gz): CGO is enabled, the binary is dynamically linked to glibc (libc, libpthread, libresolv, etc.), and it has `with_naive_outbound`. The workflow does not extract `libcronet.so` here either, so cronet is linked statically into the binary rather than shipped as a separate shared library.

The question is which of these flows do we want in nixpkgs when 1.13 becomes a stable release. I would prefer "musl" which results in a static binary with no external deps and supports `with_naive_outbound`.
