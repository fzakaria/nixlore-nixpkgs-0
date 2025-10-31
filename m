From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] segger-jlink: drop
Date: Fri, 31 Oct 2025 10:14:41 +0000
Message-ID: <447868.r3403516396@nixpkgs.nixlore.dev>
In-Reply-To: <447868@nixpkgs.nixlore.dev>
References: <447868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447868#pullrequestreview-3403516396
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Unfortunately I have toolchains that depend on running e.g. `JLinkRTTLoggerExe` in the CLI, and this would break that.

NOTE that if I build:

```
nix build --impure --expr '
(import ./default.nix {
  config = {
    allowUnfree = true;
    segger-jlink.acceptLicense = true;
    permittedInsecurePackages = [ "segger-jlink-qt4-874" ];
  };
}).segger-jlink
'
```

The linkage for `JLinkRTTLoggerExe` doesn't contain Qt at all:

```
$ ldd result/bin/JLinkRTTClientExe                                                                                                                                                                         130 ↵
        linux-vdso.so.1 (0x0000ffffa0f2b000)
        libdl.so.2 => /nix/store/cnw00vg7w28qsn4jc6vxbwlignc35w4n-glibc-2.40-66/lib/libdl.so.2 (0x0000ffffa0eb0000)
        libc.so.6 => /nix/store/cnw00vg7w28qsn4jc6vxbwlignc35w4n-glibc-2.40-66/lib/libc.so.6 (0x0000ffffa0cd0000)
        /nix/store/62yvg9afjvmwa8z17arn4giqmjzg2xd2-glibc-2.40-66/lib/ld-linux-aarch64.so.1 => /nix/store/cnw00vg7w28qsn4jc6vxbwlignc35w4n-glibc-2.40-66/lib/ld-linux-aarch64.so.1 (0x0000ffffa0ee0000)
```

Perhaps the solution might be:

- drop Qt dependency
- remove desktop/GUI-specific outputs
- wrap only those output binaries which don't have a Qt linkage
