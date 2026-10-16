From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factor-lang: 0.101 -> 0.102; Switch to pcre2; mark old versions for removal
Date: Fri, 16 Oct 2026 16:10:04 +0000
Message-ID: <573955.c6219613552@nixpkgs.nixlore.dev>
In-Reply-To: <573955@nixpkgs.nixlore.dev>
References: <573955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573955#issuecomment-6219613552
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Retrying the above script & such:

```console
$ uname -srm
Linux 5.4.210-sodp aarch64
$ nix-build --builders "" factor-darwin.nix
Stack size hard limit is 2097152, which is less than the desired 62914560. If possible, increase the hard limit, e.g. with 'ulimit -Hs 61440'.
/nix/store/qsr7pa5rcrv4vjy2gjx8cyn2lcpk43sc-hello-darwin-0-attempt
$ file result/bin/hello-darwin 
result/bin/hello-darwin: ELF 64-bit LSB pie executable, ARM aarch64, version 1 (SYSV), dynamically linked, interpreter /nix/store/hx9wvdx2l59iahwf9nmrx7rwkm6cymgs-glibc-2.44-25/lib/ld-linux-aarch64.so.1, for GNU/Linux 3.10.0, not stripped
$ tree result/
result/
├── bin
│   └── hello-darwin
└── lib
    └── factor
        └── hello.darwin
            ├── colors
            │   ├── css-colors.txt
            │   ├── factor-colors.txt
            │   ├── rgb.txt
            │   └── solarized-colors.txt
            ├── hello.darwin.out
            └── hello.darwin.out.image

6 directories, 7 files
$ result/bin/hello-darwin
Hello, Darwin
```
