From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aws-lc: allow building with prefixed symbols
Date: Thu, 12 Nov 2026 14:09:40 +0000
Message-ID: <581545.c6825890505@nixpkgs.nixlore.dev>
In-Reply-To: <581545@nixpkgs.nixlore.dev>
References: <581545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581545#issuecomment-6825890505
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the static build.
```console
$ nix-build -A pkgsStatic.aws-lc
these 2 derivations will be built:
  /nix/store/ywfbhsynh7fbqb2nrzdnv0h0syh3m04d-aws-lc-symbols.drv
  /nix/store/9k73wq0b8ra9v8dhh5mgg3zfj3rfilhs-aws-lc-static-x86_64-unknown-linux-musl-5.12.0.drv
building '/nix/store/ywfbhsynh7fbqb2nrzdnv0h0syh3m04d-aws-lc-symbols.drv'...
# command-line-arguments
loadinternal: cannot find runtime/cgo
/nix/store/3rfsjk1bck6zill4h0kpbm5434k975nv-go-1.27.3/share/go/pkg/tool/linux_amd64/link: running gcc failed: exec: "gcc": executable file not found in $PATH
gcc -m64 -s -o $WORK/b001/exe/read_symbols -rdynamic /build/go-link-3598427188/go.o

error: Cannot build '/nix/store/ywfbhsynh7fbqb2nrzdnv0h0syh3m04d-aws-lc-symbols.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/99g8s88vdn778rvj0aj3im38gjpm5bfp-aws-lc-symbols
error: Cannot build '/nix/store/9k73wq0b8ra9v8dhh5mgg3zfj3rfilhs-aws-lc-static-x86_64-unknown-linux-musl-5.12.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/c1w2d4ql1w6zqi66sgczyl33qrsqbclm-aws-lc-static-x86_64-unknown-linux-musl-5.12.0
         /nix/store/cp984kj9sz4kzfj0sz8c3xh4sx47vx58-aws-lc-static-x86_64-unknown-linux-musl-5.12.0-dev
         /nix/store/j4w5c4v43ifzvcam3mp4vhfz8pkkp3zy-aws-lc-static-x86_64-unknown-linux-musl-5.12.0-bin
```
