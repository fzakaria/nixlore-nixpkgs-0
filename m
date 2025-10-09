From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catalyst: fix build on x86_64-darwin
Date: Thu, 09 Oct 2025 17:39:30 +0000
Message-ID: <450241.c3386900226@nixpkgs.nixlore.dev>
In-Reply-To: <450241@nixpkgs.nixlore.dev>
References: <450241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450241#issuecomment-3386900226
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to build log, these symbols are unwanted.
```
2025-10-09T15:48:11.3135860Z catalyst> 29/46 Test #17: catalyst-abi-nm .......................................***Failed   17.24 sec
2025-10-09T15:48:11.3239040Z catalyst> CMake Error at /nix/build/nix-46490-916922739/source/tests/abi_tests/nm.cmake:88 (message):
2025-10-09T15:48:11.3339240Z catalyst>   Unexpected symbols found:
2025-10-09T15:48:11.3441360Z catalyst>   __ZTINSt3__113basic_filebufIcNS_11char_traitsIcEEEE,
2025-10-09T15:48:11.3543510Z catalyst>   __ZTINSt3__114basic_ifstreamIcNS_11char_traitsIcEEEE,
2025-10-09T15:48:11.3645190Z catalyst>   __ZTINSt3__114basic_ofstreamIcNS_11char_traitsIcEEEE,
2025-10-09T15:48:11.3745220Z catalyst>   __ZTINSt3__115basic_stringbufIcNS_11char_traitsIcEENS_9allocatorIcEEEE,
2025-10-09T15:48:11.3847470Z catalyst>   __ZTINSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE,
2025-10-09T15:48:11.3949800Z catalyst>   __ZTINSt3__119basic_istringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE,
2025-10-09T15:48:11.3952120Z catalyst>   __ZTINSt3__119basic_ostringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE,
2025-10-09T15:48:11.3952760Z catalyst>   __ZTSNSt3__113basic_filebufIcNS_11char_traitsIcEEEE,
2025-10-09T15:48:11.3954180Z catalyst>   __ZTSNSt3__114basic_ifstreamIcNS_11char_traitsIcEEEE,
2025-10-09T15:48:11.4055780Z catalyst>   __ZTSNSt3__114basic_ofstreamIcNS_11char_traitsIcEEEE,
2025-10-09T15:48:11.4162840Z catalyst>   __ZTSNSt3__115basic_stringbufIcNS_11char_traitsIcEENS_9allocatorIcEEEE,
2025-10-09T15:48:11.4265640Z catalyst>   __ZTSNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE,
2025-10-09T15:48:11.4368470Z catalyst>   __ZTSNSt3__119basic_istringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE,
2025-10-09T15:48:11.4470110Z catalyst>   __ZTSNSt3__119basic_ostringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE
```
I guess these symbols come from libc++ from the latest SDK.
