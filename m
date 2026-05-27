From: "chpatrick" <chpatrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] colmap: cleanup, fix on aarch64-linux and darwin
Date: Wed, 27 May 2026 14:47:29 +0000
Message-ID: <524173.c4555637045@nixpkgs.nixlore.dev>
In-Reply-To: <524173@nixpkgs.nixlore.dev>
References: <524173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524173#issuecomment-4555637045
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I'm having a hard time reproducing this on a GCP `t2a-standard`. `nix-build -A colmap` on nixpkgs `master` passes fine, as does doing the build steps by hand.

```
Architecture:                aarch64
  CPU op-mode(s):            64-bit
  Byte Order:                Little Endian
CPU(s):                      4
  On-line CPU(s) list:       0-3
Vendor ID:                   ARM
  Model name:                Neoverse-N1
    Model:                   1
    Thread(s) per core:      1
    Core(s) per socket:      4
    Socket(s):               1
    Stepping:                r3p1
    BogoMIPS:                50.00
    Flags:                   fp asimd evtstrm aes pmull sha1 sha2 crc32 atomics fphp asimdhp cpuid asi
                             mdrdm lrcpc dcpop asimddp
```

Could it be because of the number of cores?
