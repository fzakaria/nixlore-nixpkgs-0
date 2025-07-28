From: "RadxaYuntian" <RadxaYuntian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Linux 6.16
Date: Mon, 28 Jul 2025 08:04:01 +0000
Message-ID: <428988.c3126029665@nixpkgs.nixlore.dev>
In-Reply-To: <428988@nixpkgs.nixlore.dev>
References: <428988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428988#issuecomment-3126029665
X-GitHub-Login: RadxaYuntian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting build failure for `/nix/store/rarbw2bvk0xhqlqv6j7s0s5l09zgjnwm-linux-6.16-modules-shrunk.drv`:
```
root module: chacha20
  dependency already copied: /nix/store/yx8g4c76jabxzv3q0xzbj9wdygacgsd0-linux-6.16-modules/lib/modules/6.16.0/kernel/lib/crypto/libchacha.ko.xz
  dependency already copied: /nix/store/yx8g4c76jabxzv3q0xzbj9wdygacgsd0-linux-6.16-modules/lib/modules/6.16.0/kernel/arch/x86/lib/crypto/chacha-x86_64.ko.xz
  copying dependency: /nix/store/yx8g4c76jabxzv3q0xzbj9wdygacgsd0-linux-6.16-modules/lib/modules/6.16.0/kernel/crypto/chacha.ko.xz
root module: poly1305
modprobe: FATAL: Module poly1305 not found in directory /nix/store/yx8g4c76jabxzv3q0xzbj9wdygacgsd0-linux-6.16-modules/lib/modules/6.16.0
```

```
❯ find -L /nix/store/yx8g4c76jabxzv3q0xzbj9wdygacgsd0-linux-6.16-modules/lib/modules/6.16.0/ | grep poly1305
/nix/store/yx8g4c76jabxzv3q0xzbj9wdygacgsd0-linux-6.16-modules/lib/modules/6.16.0/kernel/arch/x86/lib/crypto/poly1305-x86_64.ko.xz
/nix/store/yx8g4c76jabxzv3q0xzbj9wdygacgsd0-linux-6.16-modules/lib/modules/6.16.0/kernel/arch/x86/crypto/nhpoly1305-avx2.ko.xz
/nix/store/yx8g4c76jabxzv3q0xzbj9wdygacgsd0-linux-6.16-modules/lib/modules/6.16.0/kernel/arch/x86/crypto/nhpoly1305-sse2.ko.xz
/nix/store/yx8g4c76jabxzv3q0xzbj9wdygacgsd0-linux-6.16-modules/lib/modules/6.16.0/kernel/lib/crypto/libpoly1305-generic.ko.xz
/nix/store/yx8g4c76jabxzv3q0xzbj9wdygacgsd0-linux-6.16-modules/lib/modules/6.16.0/kernel/lib/crypto/libchacha20poly1305.ko.xz
/nix/store/yx8g4c76jabxzv3q0xzbj9wdygacgsd0-linux-6.16-modules/lib/modules/6.16.0/kernel/lib/crypto/libpoly1305.ko.xz
/nix/store/yx8g4c76jabxzv3q0xzbj9wdygacgsd0-linux-6.16-modules/lib/modules/6.16.0/kernel/crypto/nhpoly1305.ko.xz
/nix/store/yx8g4c76jabxzv3q0xzbj9wdygacgsd0-linux-6.16-modules/lib/modules/6.16.0/kernel/crypto/chacha20poly1305.ko.xz
```
