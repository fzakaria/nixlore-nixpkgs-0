From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirtd: quote command substitution to fix ShellCheck warning (SC2046)
Date: Fri, 10 Oct 2025 15:12:31 +0000
Message-ID: <450627.r3324198116@nixpkgs.nixlore.dev>
In-Reply-To: <450627@nixpkgs.nixlore.dev>
References: <450627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450627#pullrequestreview-3324198116
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is broken, as a short test shows:

(inside nixpkgs)
```
λ nix-build -A qemu

λ jq -rs '[.[] | .mapping.executable.filename, .mapping."nvram-template".filename] | unique | .[]' result/share/qemu/firmware/*
/nix/store/cqii01c005vvf88r555rrh29y40zy35a-qemu-10.1.0/share/qemu/edk2-aarch64-code.fd
/nix/store/cqii01c005vvf88r555rrh29y40zy35a-qemu-10.1.0/share/qemu/edk2-arm-code.fd
/nix/store/cqii01c005vvf88r555rrh29y40zy35a-qemu-10.1.0/share/qemu/edk2-arm-vars.fd
/nix/store/cqii01c005vvf88r555rrh29y40zy35a-qemu-10.1.0/share/qemu/edk2-i386-code.fd
/nix/store/cqii01c005vvf88r555rrh29y40zy35a-qemu-10.1.0/share/qemu/edk2-i386-secure-code.fd
/nix/store/cqii01c005vvf88r555rrh29y40zy35a-qemu-10.1.0/share/qemu/edk2-i386-vars.fd
/nix/store/cqii01c005vvf88r555rrh29y40zy35a-qemu-10.1.0/share/qemu/edk2-loongarch64-code.fd
/nix/store/cqii01c005vvf88r555rrh29y40zy35a-qemu-10.1.0/share/qemu/edk2-loongarch64-vars.fd
/nix/store/cqii01c005vvf88r555rrh29y40zy35a-qemu-10.1.0/share/qemu/edk2-riscv-code.fd
/nix/store/cqii01c005vvf88r555rrh29y40zy35a-qemu-10.1.0/share/qemu/edk2-riscv-vars.fd
/nix/store/cqii01c005vvf88r555rrh29y40zy35a-qemu-10.1.0/share/qemu/edk2-x86_64-code.fd
/nix/store/cqii01c005vvf88r555rrh29y40zy35a-qemu-10.1.0/share/qemu/edk2-x86_64-secure-code.fd

λ cp -sfv "$(jq -rs '[.[] | .mapping.executable.filename, .mapping."nvram-template".filename] | unique | .[]' result/share/qemu/firmware/*)" test
cp: cannot stat '/nix/store/cqii01c005vvf88r555rrh29y40zy35a-qemu-10.1.0/share/qemu/edk2-aarch64-code.fd'$'\n''/nix/store/cqii01c005vvf88r555rrh29y40zy35a-qemu-10.1.0/share/qemu/edk2-arm-code.fd'$'\n''/nix/store/cqii01c005vvf88r555rrh29y40zy35a-qemu-10.1.0/share/qemu/edk2-arm-vars.fd'$'\n''/nix/store/cqii01c005vvf88r555rrh29y40zy35a-qemu-10.1.0/share/qemu/edk2-i386-code.fd'$'\n''/nix/store/cqii01c005vvf88r555rrh29y40zy35a-qemu-10.1.0/share/qemu/edk2-i386-secure-code.fd'$'\n''/nix/store/cqii01c005vvf88r555rrh29y40zy35a-qemu-10.1.0/share/qemu/edk2-i386-vars.fd'$'\n''/nix/store/cqii01c005vvf88r555rrh29y40zy35a-qemu-10.1.0/share/qemu/edk2-loongarch64-code.fd'$'\n''/nix/store/cqii01c005vvf88r555rrh29y40zy35a-qemu-10.1.0/share/qemu/edk2-loongarch64-vars.fd'$'\n''/nix/store/cqii01c005vvf88r555rrh29y40zy35a-qemu-10.1.0/share/qemu/edk2-riscv-code.fd'$'\n''/nix/store/cqii01c005vvf88r555rrh29y40zy35a-qemu-10.1.0/share/qemu/edk2-riscv-vars.fd'$'\n''/nix/store/cqii01c005vvf88r555rrh29y40zy35a-qemu-10.1.0/share/qemu/edk2-x86_64-code.fd'$'\n''/nix/store/cqii01c005vvf88r555rrh29y40zy35a-qemu-10.1.0/share/qemu/edk2-x86_64-secure-code.fd': No such file or directory
```
The jq command actually copies multiple files, and by quoting them, this is not working any longer
