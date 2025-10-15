From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] percona-xtrabackup_{8_4,8_0}: update to fix build with cmake4
Date: Wed, 15 Oct 2025 10:03:58 +0000
Message-ID: <451612.c3405600708@nixpkgs.nixlore.dev>
In-Reply-To: <451612@nixpkgs.nixlore.dev>
References: <451612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451612#issuecomment-3405600708
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `aarch64` build failure seems to be protobuf fallout:
```
percona-xtrabackup> In file included from /nix/store/1w9h5xlfcvcb27jjdrgchg1kwjvmsv1g-protobuf-32.1/include/google/protobuf/arena.h:36,
percona-xtrabackup>                  from /build/source/build/sql/protobuf/generated/protobuf_lite/replication_asynchronous_connection_failover.pb.h:21,
percona-xtrabackup>                  from /build/source/build/sql/protobuf/generated/protobuf_lite/replication_asynchronous_connection_failover.pb.cc:6:
percona-xtrabackup> /nix/store/1w9h5xlfcvcb27jjdrgchg1kwjvmsv1g-protobuf-32.1/include/google/protobuf/port.h: In function 'uint32_t google::protobuf::internal::Crc32(uint32_t, uint64_t)':
percona-xtrabackup> /nix/store/1w9h5xlfcvcb27jjdrgchg1kwjvmsv1g-protobuf-32.1/include/google/protobuf/port.h:798:10: error: '__builtin_arm_crc32cd'percona-xtrabackup>       |          __builtin_aarch64_crc32cx
```

It is however somewhere in the code gen, so i am not sure about where to go and fix it.
