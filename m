From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: cleanup
Date: Fri, 14 Nov 2025 13:43:52 +0000
Message-ID: <461572.c3532876896@nixpkgs.nixlore.dev>
In-Reply-To: <461572@nixpkgs.nixlore.dev>
References: <461572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461572#issuecomment-3532876896
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If this changes protobuf 31 -> 33, this might fix #460687, I'll give that build with re-enabled tests on darwin a try.

Unfortunately, it doesn't build with `protobuf_33` or with `protobuf_32` :/

```
FAILED: [code=1] release/flight-test-server
: && /nix/store/ag7fc58qzff4j1sgd7v98irhcr6vcg8v-gcc-wrapper-14.3.0/bin/g++ -Wno-noexcept-type -Wno-self-move  -fdiagnostics-color=always  -Wall -fno-semantic-interposition -msse4.2  -O3 -DNDEBUG -O2 -ftree-vectorize -Wl,--dependency-file=src/arrow/flight>
/nix/store/asc30cdibhz4d82jv1bgaadfv529xqli-binutils-2.44/bin/ld: warning: libprotobuf.so.33.0.0, needed by /nix/store/d6kslxmh2r47b8m7h86zs1jd97ll16s3-grpc-1.76.0/lib/libgrpc++.so.1.76.0, may conflict with libprotobuf.so.32.1.0
/nix/store/asc30cdibhz4d82jv1bgaadfv529xqli-binutils-2.44/bin/ld: release/libarrow.so.2200.0.0: undefined reference to `google::protobuf::internal::RepeatedPtrFieldBase::AddString()'
/nix/store/asc30cdibhz4d82jv1bgaadfv529xqli-binutils-2.44/bin/ld: release/libarrow.so.2200.0.0: undefined reference to `google::protobuf::internal::RepeatedPtrFieldBase::AddMessageLite(void* (*)(google::protobuf::Arena*))'
collect2: error: ld returned 1 exit status
```
