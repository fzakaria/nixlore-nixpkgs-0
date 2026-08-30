From: "Fumesover" <Fumesover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] libblkio: init at 1.5.0 & use with fio
Date: Sun, 30 Aug 2026 15:26:23 +0000
Message-ID: <558085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558085
X-GitHub-Login: Fumesover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Validation:
```
~$> nix build .#libblkio ; tree result/
result/
├── include
│   └── blkio.h
├── lib
│   ├── libblkio.so -> libblkio.so.1
│   ├── libblkio.so.1 -> libblkio.so.1.5.0
│   ├── libblkio.so.1.5.0
│   └── pkgconfig
│       └── blkio.pc
└── share
    └── man
        └── man3
            └── blkio.3.gz

7 directories, 6 files
~$> nix build .#fio ; tree result/
result/
├── bin
│   ├── fio
│   ├── fio2gnuplot
│   ├── fio-btrace2fio
│   ├── fio-dedupe
│   ├── fio_generate_plots
│   ├── fio-genzipf
│   ├── fio-histo-log-pctiles.py
│   ├── fio_jsonplus_clat2csv
│   ├── fiologparser_hist.py
│   ├── fiologparser.py
│   ├── fio-verify-state
│   └── genfio
└── share
    ├── fio
    │   ├── graph2D.gpm
    │   ├── graph3D.gpm
    │   └── math.gpm
    └── man
        └── man1
            ├── fio.1.gz
            ├── fio2gnuplot.1.gz
            ├── fio_generate_plots.1.gz
            └── fiologparser_hist.py.1.gz

6 directories, 19 files


# regular fio from master
~$> fio --ioengine=libblkio --libblkio_driver=io_uring --libblkio_path=test.img --filename=test.img --rw=randwrite
fio: engine libblkio not loadable
fio: failed to load engine

# with this PR
~$> nix build .#fio
~$> ./result/bin/fio --enghelp | grep libblkio
	libblkio

~$> truncate -s 256M /tmp/blkio-test.img
~$> ./result/bin/fio --name=libblkio-validation --ioengine=libblkio --libblkio_driver=io_uring --libblkio_path=/tmp/blkio-test.img --filename=/tmp/blkio-test.img --rw=randread --bs=4k --size=64M --direct=1 --iodepth=16
libblkio-validation: (g=0): rw=randread, bs=(R) 4096B-4096B, (W) 4096B-4096B, (T) 4096B-4096B, ioengine=libblkio, iodepth=16
fio-3.42
Starting 1 process

libblkio-validation: (groupid=0, jobs=1): err= 0: pid=69275: Sun Aug 30 17:24:14 2026
  read: IOPS=420k, BW=1641MiB/s (1721MB/s)(64.0MiB/39msec)
    clat (usec): min=9, max=269, avg=37.07, stdev=13.21
     lat (usec): min=9, max=270, avg=37.21, stdev=13.22
    clat percentiles (usec):
     |  1.00th=[   25],  5.00th=[   27], 10.00th=[   28], 20.00th=[   29],
     | 30.00th=[   29], 40.00th=[   30], 50.00th=[   38], 60.00th=[   42],
     | 70.00th=[   43], 80.00th=[   45], 90.00th=[   47], 95.00th=[   48],
     | 99.00th=[   84], 99.50th=[  118], 99.90th=[  200], 99.95th=[  229],
     | 99.99th=[  265]
  lat (usec)   : 10=0.01%, 20=0.18%, 50=97.97%, 100=1.04%, 250=0.78%
  lat (usec)   : 500=0.02%
  cpu          : usr=21.05%, sys=50.00%, ctx=6082, majf=0, minf=5
  IO depths    : 1=0.1%, 2=0.1%, 4=0.1%, 8=0.1%, 16=99.9%, 32=0.0%, >=64=0.0%
     submit    : 0=0.0%, 4=100.0%, 8=0.0%, 16=0.0%, 32=0.0%, 64=0.0%, >=64=0.0%
     complete  : 0=0.0%, 4=100.0%, 8=0.0%, 16=0.1%, 32=0.0%, 64=0.0%, >=64=0.0%
     issued rwts: total=16384,0,0,0 short=0,0,0,0 dropped=0,0,0,0
     latency   : target=0.00ns, window=0.00ns, percentile=100.00%, depth=16

Run status group 0 (all jobs):
   READ: bw=1641MiB/s (1721MB/s), 1641MiB/s-1641MiB/s (1721MB/s-1721MB/s), io=64.0MiB (67.1MB), run=39-39msec


```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/558085
base-commit: 116e181d52c499014ea01651ba4735069b836f83
