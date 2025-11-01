From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitcoind-knots Version: 29.2.knots20251010: Failed to start bitcoind.service
Date: Sat, 01 Nov 2025 16:04:34 +0000
Message-ID: <455675.c3476485285@nixpkgs.nixlore.dev>
In-Reply-To: <455675@nixpkgs.nixlore.dev>
References: <455675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455675#issuecomment-3476485285
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is interesting. libsodium is both found and unfound:

```
ldd /nix/store/i5scc6pcd1zn11052rwvs6kbavjazdpz-bitcoind-knots-29.2.knots20251010/bin/bitcoind
	linux-vdso.so.1 (0x00007fe68af21000)
	libzmq.so.5 => /nix/store/59af804jvzilcrjg4il5ry4jhxw0klv6-zeromq-4.3.5/lib/libzmq.so.5 (0x00007fe68ae26000)
	libsodium.so.26 => not found
	librt.so.1 => /nix/store/daamdpmaz2vjvna55ccrc30qw3qb8h6d-glibc-2.40-66/lib/librt.so.1 (0x00007fe68ae21000)
	libevent_core-2.1.so.7 => /nix/store/l8p6hw089sni0gq16c3xyh3nzpws9wz3-libevent-2.1.12/lib/libevent_core-2.1.so.7 (0x00007fe68ade9000)
	libevent_extra-2.1.so.7 => /nix/store/l8p6hw089sni0gq16c3xyh3nzpws9wz3-libevent-2.1.12/lib/libevent_extra-2.1.so.7 (0x00007fe68adc1000)
	libevent_pthreads-2.1.so.7 => /nix/store/l8p6hw089sni0gq16c3xyh3nzpws9wz3-libevent-2.1.12/lib/libevent_pthreads-2.1.so.7 (0x00007fe68adbc000)
	libevent-2.1.so.7 => /nix/store/l8p6hw089sni0gq16c3xyh3nzpws9wz3-libevent-2.1.12/lib/libevent-2.1.so.7 (0x00007fe68ad63000)
	/nix/store/h6xv1avd5a55aa5c2d3cd069j7hlcv2y-sqlite-3.50.4/lib/libsqlite3.so (0x00007fe689e6a000)
	libdb_cxx-4.8.so => /nix/store/215bky9xwd6xz3q6mfl3vf9pgw0nhr48-db-4.8.30/lib/libdb_cxx-4.8.so (0x00007fe689cae000)
	libstdc++.so.6 => /nix/store/z7a34j3xnp66rpddayyxrxwsahxccbip-gcc-14.3.0-lib/lib/libstdc++.so.6 (0x00007fe689a00000)
	libm.so.6 => /nix/store/daamdpmaz2vjvna55ccrc30qw3qb8h6d-glibc-2.40-66/lib/libm.so.6 (0x00007fe689918000)
	libgcc_s.so.1 => /nix/store/z7a34j3xnp66rpddayyxrxwsahxccbip-gcc-14.3.0-lib/lib/libgcc_s.so.1 (0x00007fe68ad33000)
	libc.so.6 => /nix/store/daamdpmaz2vjvna55ccrc30qw3qb8h6d-glibc-2.40-66/lib/libc.so.6 (0x00007fe689600000)
	/nix/store/daamdpmaz2vjvna55ccrc30qw3qb8h6d-glibc-2.40-66/lib/ld-linux-x86-64.so.2 => /nix/store/daamdpmaz2vjvna55ccrc30qw3qb8h6d-glibc-2.40-66/lib64/ld-linux-x86-64.so.2 (0x00007fe68af23000)
	libsodium.so.26 => /nix/store/i74fk40miw9py84pqilsrr2awwrd091k-libsodium-1.0.20/lib/libsodium.so.26 (0x00007fe6898a1000)
	libz.so.1 => /nix/store/z55x0q74zldi64iwamqf8wgrm2iza5rk-zlib-1.3.1/lib/libz.so.1 (0x00007fe689c90000)
	libpthread.so.0 => /nix/store/daamdpmaz2vjvna55ccrc30qw3qb8h6d-glibc-2.40-66/lib/libpthread.so.0 (0x00007fe689c8b000)

```
