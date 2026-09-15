From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcl: fix cross compilation from Darwin
Date: Tue, 15 Sep 2026 16:49:22 +0000
Message-ID: <556278.c5684326869@nixpkgs.nixlore.dev>
In-Reply-To: <556278@nixpkgs.nixlore.dev>
References: <556278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556278#issuecomment-5684326869
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this seems to break all cross builds of tcl-9_0. i think it should have been scoped to just tcl-8_6?

```
$ nix-build -A pkgsCross.aarch64-multiplatform.tcl-9_0
this derivation will be built:
  /nix/store/5cny7s5386sinmkmjwfwarn83pjlzafm-tcl-aarch64-unknown-linux-gnu-9.0.4.drv
building '/nix/store/5cny7s5386sinmkmjwfwarn83pjlzafm-tcl-aarch64-unknown-linux-gnu-9.0.4.drv'...
tcl-aarch64-unknown-linux-gnu> structuredAttrs is enabled
tcl-aarch64-unknown-linux-gnu> Running phase: unpackPhase
tcl-aarch64-unknown-linux-gnu> unpacking source archive /nix/store/rji2p7cj084nxwzbwgs905dpyzmvxh0n-source
tcl-aarch64-unknown-linux-gnu> source root is source
tcl-aarch64-unknown-linux-gnu> Running phase: patchPhase
tcl-aarch64-unknown-linux-gnu> applying patch /nix/store/qhx9zx41bdqw0y80yyvzarp4w6v9ph1r-windows-disable-tzdata.patch
tcl-aarch64-unknown-linux-gnu> patching file win/Makefile.in
tcl-aarch64-unknown-linux-gnu> patching file win/configure.ac
tcl-aarch64-unknown-linux-gnu> substitute(): ERROR: file 'unix/configure.in' does not exist
error: builder for '/nix/store/5cny7s5386sinmkmjwfwarn83pjlzafm-tcl-aarch64-unknown-linux-gnu-9.0.4.drv' failed with exit code 1;
       last 9 log lines:
       > structuredAttrs is enabled
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/rji2p7cj084nxwzbwgs905dpyzmvxh0n-source
       > source root is source
       > Running phase: patchPhase
       > applying patch /nix/store/qhx9zx41bdqw0y80yyvzarp4w6v9ph1r-windows-disable-tzdata.patch
       > patching file win/Makefile.in
       > patching file win/configure.ac
       > substitute(): ERROR: file 'unix/configure.in' does not exist
       For full logs, run:
             nix log /nix/store/5cny7s5386sinmkmjwfwarn83pjlzafm-tcl-aarch64-unknown-linux-gnu-9.0.4.drv
 ```
