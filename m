From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aws-lc: allow building with prefixed symbols
Date: Sun, 22 Nov 2026 12:15:21 +0000
Message-ID: <581545.c7078981696@nixpkgs.nixlore.dev>
In-Reply-To: <581545@nixpkgs.nixlore.dev>
References: <581545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581545#issuecomment-7078981696
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could have easily scrolled the thread to find that out, but here it is again.
```console
$ nix-build -A pkgsStatic.aws-lc
these 2 derivations will be built:
  /nix/store/4wc5vmwqgx83p1dbk9n0rxvkdm8b616n-aws-lc-symbols.drv
  /nix/store/bsrv9jmcgwlg3dyzb535m1xm6zhbaxnj-aws-lc-static-x86_64-unknown-linux-musl-5.12.0.drv
building '/nix/store/4wc5vmwqgx83p1dbk9n0rxvkdm8b616n-aws-lc-symbols.drv'...
# command-line-arguments
loadinternal: cannot find runtime/cgo
/nix/store/3rfsjk1bck6zill4h0kpbm5434k975nv-go-1.27.3/share/go/pkg/tool/linux_amd64/link: running gcc failed: exec: "gcc": executable file not found in $PATH
gcc -m64 -s -o $WORK/b001/exe/read_symbols -rdynamic /build/go-link-3153121103/go.o

error: Cannot build '/nix/store/4wc5vmwqgx83p1dbk9n0rxvkdm8b616n-aws-lc-symbols.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/bsv9xfwc3vsn1h62nziisj6q90n4zmzh-aws-lc-symbols
       Last 5 log lines:
       > # command-line-arguments
       > loadinternal: cannot find runtime/cgo
       > /nix/store/3rfsjk1bck6zill4h0kpbm5434k975nv-go-1.27.3/share/go/pkg/tool/linux_amd64/link: running gcc failed: exec: "gcc": executable file not found in $PATH
       > gcc -m64 -s -o $WORK/b001/exe/read_symbols -rdynamic /build/go-link-3153121103/go.o
       >
       For full logs, run:
         nix log /nix/store/4wc5vmwqgx83p1dbk9n0rxvkdm8b616n-aws-lc-symbols.drv
error: Cannot build '/nix/store/bsrv9jmcgwlg3dyzb535m1xm6zhbaxnj-aws-lc-static-x86_64-unknown-linux-musl-5.12.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/dmc0v5w219q3n6mk3vk16pz81rrizbma-aws-lc-static-x86_64-unknown-linux-musl-5.12.0-dev
         /nix/store/lkzy7qgbs8i3fpqhhdryjsrdvgacpj82-aws-lc-static-x86_64-unknown-linux-musl-5.12.0-bin
         /nix/store/mi8xf49vg7pqik2x0s90ah2c6y7xssm6-aws-lc-static-x86_64-unknown-linux-musl-5.12.0
```
