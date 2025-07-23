From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh: 2.75.1 -> 2.76.0
Date: Wed, 23 Jul 2025 07:09:27 +0000
Message-ID: <426374.c3106141666@nixpkgs.nixlore.dev>
In-Reply-To: <426374@nixpkgs.nixlore.dev>
References: <426374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426374#issuecomment-3106141666
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is going on here? 🤔
```console
$ env NIX_PATH=nixpkgs=channel:nixpkgs-unstable nix-build -E 'with import <nixpkgs> {}; gh.overrideAttrs (_: { env.CGO_ENABLED = 0; })'
this derivation will be built:
  /nix/store/hrnc3ablnck4y36f7l5j6hvzdc51w1sv-gh-2.76.0.drv
building '/nix/store/hrnc3ablnck4y36f7l5j6hvzdc51w1sv-gh-2.76.0.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/j6ll70y2ik0kb26fwnwc46sh11x23wp1-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
go: downloading go1.24.5 (linux/amd64)
go: download go1.24.5 for linux/amd64: toolchain not available
GOOS= GOARCH= GOARM= GOFLAGS= CGO_ENABLED= go build -o script/build script/build.go
go: downloading go1.24.5 (linux/amd64)
go: download go1.24.5 for linux/amd64: toolchain not available
make: *** [Makefile:21: script/build] Error 1
```
