From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_xanmod, linux_xanmod_latest: 2025-12-18
Date: Sat, 20 Dec 2025 10:12:56 +0000
Message-ID: <472459.c3677693176@nixpkgs.nixlore.dev>
In-Reply-To: <472459@nixpkgs.nixlore.dev>
References: <472459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472459#issuecomment-3677693176
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a heads up, xanmod 6.18.2 is failing to build for me on `nixos-25.11`:

failure.log
```shellSession
  CC [M]  drivers/ata/pata_parport/pata_parport.o
  CC [M]  drivers/ata/pata_parport/aten.o
  CC [M]  drivers/ata/pata_parport/bpck.o
  CC [M]  drivers/ata/pata_parport/comm.o
  CC [M]  drivers/ata/pata_parport/dstr.o
  CC [M]  drivers/ata/pata_parport/kbic.o
  CC [M]  drivers/ata/pata_parport/epat.o
  CC [M]  drivers/ata/pata_parport/epia.o
  CC [M]  drivers/ata/pata_parport/frpw.o
  CC [M]  drivers/ata/pata_parport/friq.o
  CC [M]  drivers/ata/pata_parport/fit2.o
  CC [M]  drivers/ata/pata_parport/fit3.o
  CC [M]  drivers/ata/pata_parport/on20.o
  CC [M]  drivers/ata/pata_parport/on26.o
  CC [M]  drivers/ata/pata_parport/ktti.o
  CC [M]  drivers/ata/pata_parport/bpck6.o
make[2]: *** [../scripts/Makefile.build:556: drivers] Error 2
make[1]: *** [/build/source/Makefile:2015: .] Error 2
make: *** [/build/source/Makefile:248: __sub-make] Error 2
error: Cannot build '/nix/store/b22pmci44r95fk5sfs7n0kwkdcpzg8j4-linux-xanmod-6.18.2.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/24hwkd41s24c3vcgv7a9hv15d678cwk2-linux-xanmod-6.18.2-dev
         /nix/store/6dsg87hyjgbn2s9mp39n8b2f9bmvk9gz-linux-xanmod-6.18.2-modules
         /nix/store/z7pv0bi87wzi7zhsiqfjyffbrmyp9yd6-linux-xanmod-6.18.2
       Last 25 log lines:
       >   CC [M]  drivers/ata/pata_of_platform.o
       >   CC [M]  drivers/ata/pata_rz1000.o
       >   CC [M]  drivers/ata/pata_acpi.o
       >   CC [M]  drivers/ata/ata_generic.o
       >   CC [M]  drivers/ata/pata_legacy.o
       >   LD [M]  drivers/ata/libata.o
       >   CC [M]  drivers/ata/pata_parport/pata_parport.o
       >   CC [M]  drivers/ata/pata_parport/aten.o
       >   CC [M]  drivers/ata/pata_parport/bpck.o
       >   CC [M]  drivers/ata/pata_parport/comm.o
       >   CC [M]  drivers/ata/pata_parport/dstr.o
       >   CC [M]  drivers/ata/pata_parport/kbic.o
       >   CC [M]  drivers/ata/pata_parport/epat.o
       >   CC [M]  drivers/ata/pata_parport/epia.o
       >   CC [M]  drivers/ata/pata_parport/frpw.o
       >   CC [M]  drivers/ata/pata_parport/friq.o
       >   CC [M]  drivers/ata/pata_parport/fit2.o
       >   CC [M]  drivers/ata/pata_parport/fit3.o
       >   CC [M]  drivers/ata/pata_parport/on20.o
       >   CC [M]  drivers/ata/pata_parport/on26.o
       >   CC [M]  drivers/ata/pata_parport/ktti.o
       >   CC [M]  drivers/ata/pata_parport/bpck6.o
       > make[2]: *** [../scripts/Makefile.build:556: drivers] Error 2
       > make[1]: *** [/build/source/Makefile:2015: .] Error 2
       > make: *** [/build/source/Makefile:248: __sub-make] Error 2
       For full logs, run:
         nix log /nix/store/b22pmci44r95fk5sfs7n0kwkdcpzg8j4-linux-xanmod-6.18.2.drv

```
Full log: [linux-xanmod-6.18.2.drv.log](https://github.com/user-attachments/files/24271009/linux-xanmod-6.18.2.drv.log)
