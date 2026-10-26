From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/rustc-wrapper: use target runtime shell
Date: Mon, 26 Oct 2026 13:29:22 +0000
Message-ID: <562139.c6417209156@nixpkgs.nixlore.dev>
In-Reply-To: <562139@nixpkgs.nixlore.dev>
References: <562139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562139#issuecomment-6417209156
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Validated : 

without PR

```
nix build --impure --expr '(import ./. {}).pkgsCross.riscv64.rustc' -o rustc-rv -L
```

```
head -1 rustc-rv/bin/rustc
#!/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/bash
```

```
file /nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/bash
/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/bash: ELF 64-bit LSB pie executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/h4wfwic161kxrr74jlzla5lsm28hgary-glibc-2.44-25/lib/ld-linux-x86-64.so.2, BuildID[sha1]=0f96d42d919b8253ee8b299303047e1475ab7c2a, for GNU/Linux 3.10.0, not stripped
```

With PR : 

```
head -1 rustc-rv/bin/rustc
#!/nix/store/xlyk2ps4j7cqskmpln7833pq8lrwj5gz-bash-riscv64-unknown-linux-gnu-5.3p15/bin/bash
```

```
file /nix/store/xlyk2ps4j7cqskmpln7833pq8lrwj5gz-bash-riscv64-unknown-linux-gnu-5.3p15/bin/bash
/nix/store/xlyk2ps4j7cqskmpln7833pq8lrwj5gz-bash-riscv64-unknown-linux-gnu-5.3p15/bin/bash: ELF 64-bit LSB pie executable, UCB RISC-V, RVC, double-float ABI, version 1 (SYSV), dynamically linked, interpreter /nix/store/xl42rg6kqhzzkfbfs75h4r0f161labhl-glibc-riscv64-unknown-linux-gnu-2.44-25/lib/ld-linux-riscv64-lp64d.so.1, BuildID[sha1]=eb98343ac62ec8068863df1312528726aab2bb78, for GNU/Linux 4.15.0, not stripped
```
