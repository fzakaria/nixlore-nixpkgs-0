From: "preArcMed821" <preArcMed821@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bluetui: Missing dbus runtime dependency
Date: Tue, 31 Mar 2026 19:57:10 +0000
Message-ID: <505434.c4165102629@nixpkgs.nixlore.dev>
In-Reply-To: <505434@nixpkgs.nixlore.dev>
References: <505434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505434#issuecomment-4165102629
X-GitHub-Login: preArcMed821
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @matthiasbeyer . I followed these steps on the same machine:

```bash
git clone https://github.com/NixOS/nixpkgs
cd nixpkgs
# edit pkgs/by-name/bl/bluetui/package.nix changing dbus.lib
nix build .#bluetui
```

Then running:
```
ldd ./result/bin/bluetui
	linux-vdso.so.1 (0x00007fd6ec6b4000)
	libgcc_s.so.1 => /nix/store/ab3753m6i7isgvzphlar0a8xb84gl96i-gcc-15.2.0-lib/lib/libgcc_s.so.1 (0x00007fd6ec67f000)
	libm.so.6 => /nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libm.so.6 (0x00007fd6ec587000)
	libc.so.6 => /nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libc.so.6 (0x00007fd6ebe00000)
	/nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/ld-linux-x86-64.so.2 => /nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib64/ld-linux-x86-64.so.2 (0x00007fd6ec6b6000)
```

When I run `./result/bin/bluetui` the app launches fine but running `bluetui` still fails with error
