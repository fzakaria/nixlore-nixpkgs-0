From: "MortenMunk" <MortenMunk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Uppaal: add verifyta as output
Date: Thu, 15 Jan 2026 21:55:41 +0000
Message-ID: <480353.r3667766807@nixpkgs.nixlore.dev>
In-Reply-To: <480353@nixpkgs.nixlore.dev>
References: <480353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480353#pullrequestreview-3667766807
X-GitHub-Login: MortenMunk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I was not able to run this locally on NixOS without adding some dependencies and linking them.

Below is what made it work for me:

add following as inputs
```nix
  autoPatchelfHook,
  stdenv,
  libxml2,
  zlib,
  openssl,
```

add below to nativeBuildInputs
```nix
    autoPatchelfHook
```

add below to buildInputs
```nix
    stdenv.cc.cc.lib
    openssl
    libxml2
    zlib
```

and add following in the install phase, right after ```nix cp -r * $out/lib/uppaal``` that was on line 60

```nix
    rm -f $out/lib/uppaal/bin/lib/libc.so*
    rm -f $out/lib/uppaal/bin/lib/libm.so*
    rm -f $out/lib/uppaal/bin/lib/libgcc_s.so*
    rm -f $out/lib/uppaal/bin/lib/libstdc++.so*
    rm -f $out/lib/uppaal/bin/lib/ld-linux.so*

    rm -f $out/lib/uppaal/bin/libcrypto.so*
    rm -f $out/lib/uppaal/bin/libssl.so*
```

Just to avoid conflict with the old .so files they bunded with Uppaal..

I would like someone more experienced than me to confirm if above is best practice, but it seemed to make it work for me :+1:
