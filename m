From: "johnhamelink" <johnhamelink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stm32cubeprog: init at 2.21.0
Date: Fri, 30 Jan 2026 12:04:26 +0000
Message-ID: <475250.c3823369265@nixpkgs.nixlore.dev>
In-Reply-To: <475250@nixpkgs.nixlore.dev>
References: <475250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475250#issuecomment-3823369265
X-GitHub-Login: johnhamelink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there, I have a few issues with this package:

## What works:
- Using the GUI, I can connect to devices via STLink, view memory, option bytes, maintain the FUS, etc

## What does not work:
- The CLI tools do not seem to work: "STM32_Programmer_CLI" simply returns "STM32_Programmer_CLI: error while loading shared libraries: ": cannot open shared object file: No such file or directory"
- In the GUI, J-Link/Flasher does not work "Error: Could not connect to the J-Link/Flasher, Library not found !"
- Because this is just a package, the udev rules for STLink or J-Link aren't installed. I found them here: https://github.com/fdnt7/stm32cubeide-nix/blob/main/flake.nix#L399

EDIT: with regard to the CLI tool, running strace shows the following issue:
```
strace ./result/bin/STM32_Programmer_CLI
<snip>
access("/etc/ld-nix.so.preload", R_OK)  = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qnamc978gh40gj3zl1s4yyk2xlhkiskl-pipewire-1.4.9-jack/lib/glibc-hwcaps/x86-64-v4/\"", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/qnamc978gh40gj3zl1s4yyk2xlhkiskl-pipewire-1.4.9-jack/lib/glibc-hwcaps/x86-64-v4/", 0x7ffc85a2b360, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qnamc978gh40gj3zl1s4yyk2xlhkiskl-pipewire-1.4.9-jack/lib/glibc-hwcaps/x86-64-v3/\"", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/qnamc978gh40gj3zl1s4yyk2xlhkiskl-pipewire-1.4.9-jack/lib/glibc-hwcaps/x86-64-v3/", 0x7ffc85a2b360, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qnamc978gh40gj3zl1s4yyk2xlhkiskl-pipewire-1.4.9-jack/lib/glibc-hwcaps/x86-64-v2/\"", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/qnamc978gh40gj3zl1s4yyk2xlhkiskl-pipewire-1.4.9-jack/lib/glibc-hwcaps/x86-64-v2/", 0x7ffc85a2b360, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qnamc978gh40gj3zl1s4yyk2xlhkiskl-pipewire-1.4.9-jack/lib/\"", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/qnamc978gh40gj3zl1s4yyk2xlhkiskl-pipewire-1.4.9-jack/lib/", {st_mode=S_IFDIR|0555, st_size=4096, ...}, 0) = 0
openat(AT_FDCWD, "/nix/store/wb6rhpznjfczwlwx23zmdrrw74bayxw4-glibc-2.42-47/etc/ld.so.cache", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/wb6rhpznjfczwlwx23zmdrrw74bayxw4-glibc-2.42-47/lib/glibc-hwcaps/x86-64-v4/\"", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/wb6rhpznjfczwlwx23zmdrrw74bayxw4-glibc-2.42-47/lib/glibc-hwcaps/x86-64-v4/", 0x7ffc85a2b360, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/wb6rhpznjfczwlwx23zmdrrw74bayxw4-glibc-2.42-47/lib/glibc-hwcaps/x86-64-v3/\"", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/wb6rhpznjfczwlwx23zmdrrw74bayxw4-glibc-2.42-47/lib/glibc-hwcaps/x86-64-v3/", 0x7ffc85a2b360, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/wb6rhpznjfczwlwx23zmdrrw74bayxw4-glibc-2.42-47/lib/glibc-hwcaps/x86-64-v2/\"", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/wb6rhpznjfczwlwx23zmdrrw74bayxw4-glibc-2.42-47/lib/glibc-hwcaps/x86-64-v2/", 0x7ffc85a2b360, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/wb6rhpznjfczwlwx23zmdrrw74bayxw4-glibc-2.42-47/lib/\"", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/wb6rhpznjfczwlwx23zmdrrw74bayxw4-glibc-2.42-47/lib/", {st_mode=S_IFDIR|0555, st_size=4096, ...}, 0) = 0
openat(AT_FDCWD, "/nix/store/kbijm6lc9va8xann3cfyam0vczzmwkxj-xgcc-15.2.0-libgcc/lib/glibc-hwcaps/x86-64-v4/\"", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/kbijm6lc9va8xann3cfyam0vczzmwkxj-xgcc-15.2.0-libgcc/lib/glibc-hwcaps/x86-64-v4/", 0x7ffc85a2b360, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/kbijm6lc9va8xann3cfyam0vczzmwkxj-xgcc-15.2.0-libgcc/lib/glibc-hwcaps/x86-64-v3/\"", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/kbijm6lc9va8xann3cfyam0vczzmwkxj-xgcc-15.2.0-libgcc/lib/glibc-hwcaps/x86-64-v3/", 0x7ffc85a2b360, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/kbijm6lc9va8xann3cfyam0vczzmwkxj-xgcc-15.2.0-libgcc/lib/glibc-hwcaps/x86-64-v2/\"", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/kbijm6lc9va8xann3cfyam0vczzmwkxj-xgcc-15.2.0-libgcc/lib/glibc-hwcaps/x86-64-v2/", 0x7ffc85a2b360, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/kbijm6lc9va8xann3cfyam0vczzmwkxj-xgcc-15.2.0-libgcc/lib/\"", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/kbijm6lc9va8xann3cfyam0vczzmwkxj-xgcc-15.2.0-libgcc/lib/", {st_mode=S_IFDIR|0555, st_size=4096, ...}, 0) = 0
writev(2, [{iov_base="./result/bin/STM32_Programmer_CL"..., iov_len=33}, {iov_base=": ", iov_len=2}, {iov_base="error while loading shared libra"..., iov_len=36}, {iov_base=": ", iov_len=2}, {iov_base="\"", iov_len=1}, {iov_base=": ", iov_len=2}, {iov_base="cannot open shared object file", iov_len=30}, {iov_base=": ", iov_len=2}, {iov_base="No such file or directory", iov_len=25}, {iov_base="\n", iov_len=1}], 10./result/bin/STM32_Programmer_CLI: error while loading shared libraries: ": cannot open shared object file: No such file or directory
) = 134
exit_group(127)                         = ?
```
```
ldd ..STM32_Programmer_CLI-wrapped-wrapped 
./..STM32_Programmer_CLI-wrapped-wrapped: ./..STM32_Programmer_CLI-wrapped-wrapped: no version information available (required by ./..STM32_Programmer_CLI-wrapped-wrapped)
./..STM32_Programmer_CLI-wrapped-wrapped: ./..STM32_Programmer_CLI-wrapped-wrapped: no version information available (required by ./..STM32_Programmer_CLI-wrapped-wrapped)
./..STM32_Programmer_CLI-wrapped-wrapped: ./..STM32_Programmer_CLI-wrapped-wrapped: no version information available (required by ./..STM32_Programmer_CLI-wrapped-wrapped)
./..STM32_Programmer_CLI-wrapped-wrapped: ./..STM32_Programmer_CLI-wrapped-wrapped: no version information available (required by ./..STM32_Programmer_CLI-wrapped-wrapped)
./..STM32_Programmer_CLI-wrapped-wrapped: ./..STM32_Programmer_CLI-wrapped-wrapped: no version information available (required by ./..STM32_Programmer_CLI-wrapped-wrapped)
./..STM32_Programmer_CLI-wrapped-wrapped: ./..STM32_Programmer_CLI-wrapped-wrapped: no version information available (required by ./..STM32_Programmer_CLI-wrapped-wrapped)
./..STM32_Programmer_CLI-wrapped-wrapped: ./..STM32_Programmer_CLI-wrapped-wrapped: no version information available (required by ./..STM32_Programmer_CLI-wrapped-wrapped)
./..STM32_Programmer_CLI-wrapped-wrapped: ./..STM32_Programmer_CLI-wrapped-wrapped: no version information available (required by ./..STM32_Programmer_CLI-wrapped-wrapped)
./..STM32_Programmer_CLI-wrapped-wrapped: ./..STM32_Programmer_CLI-wrapped-wrapped: no version information available (required by ./..STM32_Programmer_CLI-wrapped-wrapped)
./..STM32_Programmer_CLI-wrapped-wrapped: ./..STM32_Programmer_CLI-wrapped-wrapped: no version information available (required by ./..STM32_Programmer_CLI-wrapped-wrapped)
./..STM32_Programmer_CLI-wrapped-wrapped: ./..STM32_Programmer_CLI-wrapped-wrapped: no version information available (required by ./..STM32_Programmer_CLI-wrapped-wrapped)
./..STM32_Programmer_CLI-wrapped-wrapped: ./..STM32_Programmer_CLI-wrapped-wrapped: no version information available (required by ./..STM32_Programmer_CLI-wrapped-wrapped)
./..STM32_Programmer_CLI-wrapped-wrapped: ./..STM32_Programmer_CLI-wrapped-wrapped: no version information available (required by ./..STM32_Programmer_CLI-wrapped-wrapped)
./..STM32_Programmer_CLI-wrapped-wrapped: ./..STM32_Programmer_CLI-wrapped-wrapped: no version information available (required by ./..STM32_Programmer_CLI-wrapped-wrapped)
./..STM32_Programmer_CLI-wrapped-wrapped: ./..STM32_Programmer_CLI-wrapped-wrapped: no version information available (required by ./..STM32_Programmer_CLI-wrapped-wrapped)
	/nix/store/wb6rhpznjfczwlwx23zmdrrw74bayxw4-glibc-2.42-47/lib/ld-linux-x86-64.so.2 => /nix/store/wb6rhpznjfczwlwx23zmdrrw74bayxw4-glibc-2.42-47/lib64/ld-linux-x86-64.so.2 (0x00007f719ad59000)
	linux-vdso.so.1 (0x00007f719ad57000)
	" => not found
		3 => not found
```
