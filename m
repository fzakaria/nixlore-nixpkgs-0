From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: 5.8.4 -> 5.9.0
Date: Wed, 25 Mar 2026 12:22:38 +0000
Message-ID: <502646.c4126165490@nixpkgs.nixlore.dev>
In-Reply-To: <502646@nixpkgs.nixlore.dev>
References: <502646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502646#issuecomment-4126165490
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  This shouldn't cause all tests to be rebuilt unless I'm missing something.

I wouldn't know, but we have tools:
```
$ nix why-depends -f. --derivation nixosTests.knot wolfssl | cat
/nix/store/hxbz3k5mzyxgrhcsc5km35ldif623kgr-vm-test-run-knot.drv
└───/nix/store/3vh276il7kddkg647xc0brawrnkjfzsz-nixos-test-driver-knot.drv
    └───/nix/store/jwp59pv9grlqygpnymr3bzmqyrn2rdg9-nixos-test-driver-1.1.drv
        └───/nix/store/m543r4p6z6ng691bw8n87a91kmaff5gb-vde2-2.3.3.drv
            └───/nix/store/0j0f79c314i784gb9v3r07jb1jvgjx17-wolfssl-all-5.8.4.drv
```
