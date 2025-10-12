From: "M0streng0" <M0streng0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caido: support for linux-aarch64 and Darwin platforms
Date: Sun, 12 Oct 2025 05:47:52 +0000
Message-ID: <451064.c3393958189@nixpkgs.nixlore.dev>
In-Reply-To: <451064@nixpkgs.nixlore.dev>
References: <451064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451064#issuecomment-3393958189
X-GitHub-Login: M0streng0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay. I didn't know the differences, but now I can tell that it really needs to be with the `_7zz` package since it's an APFS-formatted package:

```bash
$ 7z l caido-desktop-aarch64.dmg

7-Zip [64] 17.05 : Copyright (c) 1999-2021 Igor Pavlov : 2017-08-28
p7zip Version 17.05 (locale=en_US.UTF-8,Utf16=on,HugeFiles=on,64 bits,12 CPUs LE)

Scanning the drive for archives:
1 file, 159601988 bytes (153 MiB)

Listing archive: caido-desktop-aarch64.dmg

--
Path = caido-desktop-aarch64.dmg
Type = Dmg
Physical Size = 159601988
Method = Copy Zero2 ZLIB CRC
Blocks = 417

   Date      Time    Attr         Size   Compressed  Name
------------------- ----- ------------ ------------  ------------------------
                    .....          512           30  0.MBR
                    .....          512           75  1.Primary GPT Header
                    .....        16384          117  2.Primary GPT Table
                    .....         3072            0  3.free
                    .....    525526016    159568858  4.Apple_APFS
                    .....          512            0  5.free
                    .....        16384          117  6.Backup GPT Table
                    .....          512           76  7.Backup GPT Header
------------------- ----- ------------ ------------  ------------------------
                             525563904    159569273  8 files
```

I'm going to fix the commit with the necessary changes, and hopefully it will work flawlessly after that.
