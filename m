From: "MicroTransactionsMatterToo" <MicroTransactionsMatterToo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet-sdk_11: dotnet 11 breaks all debuggers (to varying degrees) due to faulty patching of symbols from `libunwind` in `libmscordaccore.so`
Date: Thu, 17 Sep 2026 03:35:23 +0000
Message-ID: <563805.c5708072562@nixpkgs.nixlore.dev>
In-Reply-To: <563805@nixpkgs.nixlore.dev>
References: <563805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563805#issuecomment-5708072562
X-GitHub-Login: MicroTransactionsMatterToo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it seems the binary SDK works fine. I've included the output of running `ldd -d` on both of them below, the main difference seems to be that the binary `.so` is not stripped, and properly declares `_Ux86_64_step` as an external symbol. 

I'm not an expert on how Linux loads dynamic libraries, but I can't see anything about `_Ux86_64_step` actually being resolved when running debugging using `LD_DEBUG=all`, which suggests to me the reason the binary SDK works is because the dynamic linker doesn't try to resolve the symbol until it's actually called. Presumably if that part of code was called it'd segfault? 

The reason `dotnet-sdk_11` breaks seems to be that stripped `.so` removes the dynamic symbol for `_Ux86_64_step`, but it's still defined in the `.plt`, and `.got`, so I presume the linker tries to immediately resolve them, can't find it, and aborts the load immediately, rather than lazy-loading it.

This is just a hypothesis, but given the defect in the `.so` is present in both I have to assume it's the fact the binary SDK's `.so` is not stripped that makes the difference.


#### `dotNetCorePackages.sdk_11_0-bin`
```
	linux-vdso.so.1 (0x00007733c8fc0000)
	libgcc_s.so.1 => /nix/store/604gsr59rj7dzd0nrhp143rpvf7gyiaz-gcc-15.3.0-lib/lib/libgcc_s.so.1 (0x00007733c8d97000)
	libpthread.so.0 => /nix/store/lm3pknxi0ipypy3lxh1wmm8wvvavdwrn-glibc-2.42-84/lib/libpthread.so.0 (0x00007733c8d92000)
	librt.so.1 => /nix/store/lm3pknxi0ipypy3lxh1wmm8wvvavdwrn-glibc-2.42-84/lib/librt.so.1 (0x00007733c8d8d000)
	libdl.so.2 => /nix/store/lm3pknxi0ipypy3lxh1wmm8wvvavdwrn-glibc-2.42-84/lib/libdl.so.2 (0x00007733c8d86000)
	libstdc++.so.6 => /nix/store/604gsr59rj7dzd0nrhp143rpvf7gyiaz-gcc-15.3.0-lib/lib/libstdc++.so.6 (0x00007733c8a00000)
	libm.so.6 => /nix/store/lm3pknxi0ipypy3lxh1wmm8wvvavdwrn-glibc-2.42-84/lib/libm.so.6 (0x00007733c8c8e000)
	libc.so.6 => /nix/store/lm3pknxi0ipypy3lxh1wmm8wvvavdwrn-glibc-2.42-84/lib/libc.so.6 (0x00007733c8600000)
	/nix/store/rkiwrqh8g6gs5rws4bf1s3mrdcs15gm9-glibc-2.42-84/lib64/ld-linux-x86-64.so.2 (0x00007733c8fc2000)
undefined symbol: _Ux86_64_step	(./libmscordaccore.so)
undefined symbol: _Ux86_64_init_remote	(./libmscordaccore.so)
undefined symbol: _Ux86_64_get_proc_info_in_range	(./libmscordaccore.so)
undefined symbol: _Ux86_64_create_addr_space	(./libmscordaccore.so)
undefined symbol: _Ux86_64_is_signal_frame	(./libmscordaccore.so)
undefined symbol: _Ux86_64_destroy_addr_space	(./libmscordaccore.so)
undefined symbol: _Ux86_64_get_reg	(./libmscordaccore.so)
```

#### `dotnet-sdk_11`
```
	linux-vdso.so.1 (0x000078e7d58dd000)
	libgcc_s.so.1 => /nix/store/wkiqjb44n5k0fwhmc523dvflspd47q3b-gcc-15.3.0-libgcc/lib/libgcc_s.so.1 (0x000078e7d56b1000)
	libpthread.so.0 => /nix/store/rkiwrqh8g6gs5rws4bf1s3mrdcs15gm9-glibc-2.42-84/lib/libpthread.so.0 (0x000078e7d56ac000)
	librt.so.1 => /nix/store/rkiwrqh8g6gs5rws4bf1s3mrdcs15gm9-glibc-2.42-84/lib/librt.so.1 (0x000078e7d56a7000)
	libdl.so.2 => /nix/store/rkiwrqh8g6gs5rws4bf1s3mrdcs15gm9-glibc-2.42-84/lib/libdl.so.2 (0x000078e7d56a2000)
	libstdc++.so.6 => /nix/store/604gsr59rj7dzd0nrhp143rpvf7gyiaz-gcc-15.3.0-lib/lib/libstdc++.so.6 (0x000078e7d5400000)
	libm.so.6 => /nix/store/rkiwrqh8g6gs5rws4bf1s3mrdcs15gm9-glibc-2.42-84/lib/libm.so.6 (0x000078e7d5308000)
	libc.so.6 => /nix/store/rkiwrqh8g6gs5rws4bf1s3mrdcs15gm9-glibc-2.42-84/lib/libc.so.6 (0x000078e7d5000000)
	/nix/store/rkiwrqh8g6gs5rws4bf1s3mrdcs15gm9-glibc-2.42-84/lib64/ld-linux-x86-64.so.2 (0x000078e7d58df000)
```
