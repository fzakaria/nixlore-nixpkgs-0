From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-go: enable static build via CGO_ENABLED=0
Date: Thu, 13 Nov 2025 22:31:04 +0000
Message-ID: <440958.c3529983650@nixpkgs.nixlore.dev>
In-Reply-To: <440958@nixpkgs.nixlore.dev>
References: <440958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440958#issuecomment-3529983650
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And this is the error on building `pkgs.pkgsStatic.wireguard-go` with my patch (i.e. `env.CGO_ENABLED = 0`):

```
building '/nix/store/aa5g32j9a093j16l3g7w9zh12b1j22am-wireguard-go-static-x86_64-unknown-linux-musl-0-unstable-2023-12-11.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/5ascjfw96jsxmgbhvv2ar2y5vvmsa4h7-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Building subPackage ./.
Running phase: checkPhase
go test ./...
?       golang.zx2c4.com/wireguard      [no test files]
fork/exec /build/go-build1478230407/b144/conn.test: no such file or directory
FAIL    golang.zx2c4.com/wireguard/conn 0.000s
?       golang.zx2c4.com/wireguard/conn/bindtest        [no test files]
fork/exec /build/go-build1478230407/b169/device.test: no such file or directory
FAIL    golang.zx2c4.com/wireguard/device       0.000s
?       golang.zx2c4.com/wireguard/ipc  [no test files]
fork/exec /build/go-build1478230407/b173/ratelimiter.test: no such file or directory
FAIL    golang.zx2c4.com/wireguard/ratelimiter  0.000s
fork/exec /build/go-build1478230407/b176/replay.test: no such file or directory
FAIL    golang.zx2c4.com/wireguard/replay       0.000s
?       golang.zx2c4.com/wireguard/rwcancel     [no test files]
fork/exec /build/go-build1478230407/b180/tai64n.test: no such file or directory
FAIL    golang.zx2c4.com/wireguard/tai64n       0.000s
fork/exec /build/go-build1478230407/b201/tun.test: no such file or directory
FAIL    golang.zx2c4.com/wireguard/tun  0.000s
?       golang.zx2c4.com/wireguard/tun/netstack [no test files]
?       golang.zx2c4.com/wireguard/tun/tuntest  [no test files]
FAIL
make: *** [Makefile:26: test] Error 1
error: builder for '/nix/store/aa5g32j9a093j16l3g7w9zh12b1j22am-wireguard-go-static-x86_64-unknown-linux-musl-0-unstable-2023-12-11.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/v3p525fms6xrnpp6085xjzr33kfk6pmx-runtime-env.drv' failed to build
make: *** [Makefile:3: default] Error 100
``
