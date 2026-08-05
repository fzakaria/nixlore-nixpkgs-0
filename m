From: "iam-TJ" <iam-TJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: add MODULE_DECOMPRESS to common-config.nix
Date: Wed, 05 Aug 2026 08:05:37 +0000
Message-ID: <546157.c5189223672@nixpkgs.nixlore.dev>
In-Reply-To: <546157@nixpkgs.nixlore.dev>
References: <546157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546157#issuecomment-5189223672
X-GitHub-Login: iam-TJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also found a claim in a test file that 1 MiB is the [maximum supported dictionary size](https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/lib/xz/xz_dec_test.c?h=v7.1#n16), though I haven’t found this corroborated in the actual code.

In kernel's `kernel/module/decompress.c`  we use
```
xz_dec = xz_dec_init(XZ_DYNALLOC, (u32)-1);
```
so in theory the decompressor won't be affected by the dictionary size since `dict_max` is 4GiB -1.

In the out-of-kernel embedded xz [0] it claims "LZMA2 supports at most 3 GiB dictionary".

In kernel documentation recommends smaller dictionary sizes for embedded scenarios but larger can be used [1]

[0] https://github.com/tukaani-project/xz-embedded

[1] https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/Documentation/staging/xz.rst
