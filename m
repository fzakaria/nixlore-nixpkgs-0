From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amazon-ion: missing dependencies for c_ext module
Date: Thu, 13 Nov 2025 22:13:13 +0000
Message-ID: <461284.c3529931922@nixpkgs.nixlore.dev>
In-Reply-To: <461284@nixpkgs.nixlore.dev>
References: <461284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461284#issuecomment-3529931922
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did attempted to fix it on top of 25e53aa156d47bad5082ff7618f5feb1f5e02d01

[0001-WIP-python3Packages.amazon-ion-include-c_ext-module.patch](https://github.com/user-attachments/files/23535565/0001-WIP-python3Packages.amazon-ion-include-c_ext-module.patch)

But faced problem with incorrect RPATH

```
       > RPATH of binary /nix/store/v23ms8k7bcgfijxk9agdq2yc0w33q1qv-python3.12-amazon-ion-0.13.0/lib/python3.12/site-packages/amazon/ion/ion-c-build/lib/libionc.so contains a forbidden reference to /build/
```
Corresponding file have:
```
 0x000000000000001d (RUNPATH)            Library runpath: [/build/source/ion-c/build/release/decNumber:/nix/store/g8zyryr9cr6540xsyg4avqkwgxpnwj2a-glibc-2.40-66/lib]
```
