From: "psychomario" <psychomario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: incus: incus-agent static builds with interpreter unusable on non-nix Linux VMs
Date: Sun, 07 Dec 2025 13:59:38 +0000
Message-ID: <468512.c3622121082@nixpkgs.nixlore.dev>
In-Reply-To: <468512@nixpkgs.nixlore.dev>
References: <468512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468512#issuecomment-3622121082
X-GitHub-Login: psychomario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm just using patchelf as a tool to print out the interpreter, it's not doing any patching. You can see the same with readelf:

```
❯ readelf -l /nix/store/hhj75am4p5pwk2iw35k84alhmjkfpkir-incus-6.18.0/share/agent/incus-agent.linux.x86_64

Elf file type is DYN (Position-Independent Executable file)                                                                                                                               Entry point 0x485300                                                                                                                                                                      There are 11 program headers, starting at offset 64

Program Headers:
  Type           Offset             VirtAddr           PhysAddr
                 FileSiz            MemSiz              Flags  Align
  PHDR           0x0000000000000040 0x0000000000400040 0x0000000000400040
                 0x0000000000000268 0x0000000000000268  R      0x1000
  INTERP         0x0000000000000fad 0x0000000000400fad 0x0000000000400fad
                 0x0000000000000053 0x0000000000000053  R      0x1
      [Requesting program interpreter: /nix/store/rcp9sdrrq8sfxkm5zdykglx7hd2gzbfy-glibc-2.40-66/lib/ld-linux-x86-64.so.2]
[snipped for brevity]
 Section to Segment mapping:
  Segment Sections...
   00
   01     .interp
[snipped for brevity]

❯ ldd /nix/store/hhj75am4p5pwk2iw35k84alhmjkfpkir-incus-6.18.0/share/agent/incus-agent.linux.x86_64
        statically linked
```
