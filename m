From: "VZstless" <VZstless@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snmalloc: init at 0.7.4
Date: Tue, 14 Apr 2026 15:07:39 +0000
Message-ID: <500360.c4244981620@nixpkgs.nixlore.dev>
In-Reply-To: <500360@nixpkgs.nixlore.dev>
References: <500360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500360#issuecomment-4244981620
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On ELF platforms, the build produces a binary `libsnmallocshim.so`. This file can be LD_PRELOADed to use the allocator in place of the system allocator, for example, you can run the build script using the snmalloc as the allocator for your toolchain: `LD_PRELOAD=/usr/local/lib/libsnmallocshim.so ninja`
reference: https://github.com/microsoft/snmalloc/blob/main/docs/BUILDING.md#building-on-unix-like-platforms
