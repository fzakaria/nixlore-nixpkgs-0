From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-go: enable static build via CGO_ENABLED=0
Date: Thu, 13 Nov 2025 22:29:26 +0000
Message-ID: <440958.c3529979554@nixpkgs.nixlore.dev>
In-Reply-To: <440958@nixpkgs.nixlore.dev>
References: <440958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440958#issuecomment-3529979554
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so this is the error on building `pkgs.pkgsStatic.wireguard-go` without my patch (i.e. `env.CGO_ENABLED = 1`):

```
copying path '/nix/store/5ascjfw96jsxmgbhvv2ar2y5vvmsa4h7-source' from 'https://cache.nixos.org'...
copying path '/nix/store/mv32qvnnwxw2h1i1kk9mwkr751z2b4jl-git-minimal-2.50.1' from 'https://cache.nixos.org'...
building '/nix/store/wqnffc2f2430gfmy62bilig76i8psn8s-wireguard-go-0-unstable-2023-12-11-go-modules-x86_64-unknown-linux-musl.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/5ascjfw96jsxmgbhvv2ar2y5vvmsa4h7-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
go: downloading golang.org/x/sys v0.12.0
go: downloading golang.org/x/net v0.15.0
go: downloading gvisor.dev/gvisor v0.0.0-20230927004350-cbd86285d259
go: downloading golang.zx2c4.com/wintun v0.0.0-20230126152724-0fa3db229ce2
go: downloading golang.org/x/crypto v0.13.0
go: downloading github.com/google/btree v1.0.1
go: downloading golang.org/x/time v0.0.0-20220210224613-90d013bbcef8
Running phase: installPhase
building '/nix/store/20y7x12srnrbd9dmg9pfhdhqcgblkc2k-wireguard-go-static-x86_64-unknown-linux-musl-0-unstable-2023-12-11.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/5ascjfw96jsxmgbhvv2ar2y5vvmsa4h7-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Building subPackage ./.
# golang.zx2c4.com/wireguard
net(.text): relocation target __errno_location not defined
net(.text): relocation target getaddrinfo not defined
net(.text): relocation target free not defined
net(.text): relocation target freeaddrinfo not defined
net(.text): relocation target gai_strerror not defined
runtime/cgo(.text): relocation target stderr not defined
runtime/cgo(.text): relocation target fwrite not defined
runtime/cgo(.text): relocation target vfprintf not defined
runtime/cgo(.text): relocation target fputc not defined
runtime/cgo(.text): relocation target abort not defined
runtime/cgo(.text): relocation target pthread_mutex_lock not defined
runtime/cgo(.text): relocation target pthread_cond_wait not defined
runtime/cgo(.text): relocation target pthread_mutex_unlock not defined
runtime/cgo(.text): relocation target pthread_key_create not defined
runtime/cgo(.text): relocation target stderr not defined
runtime/cgo(.text): relocation target fprintf not defined
runtime/cgo(.text): relocation target abort not defined
runtime/cgo(.text): relocation target pthread_setspecific not defined
runtime/cgo(.text): relocation target pthread_cond_broadcast not defined
runtime/cgo(.text): relocation target pthread_create not defined
runtime/cgo(.text): relocation target nanosleep not defined
/nix/store/mlmwri43w9jch42vw8nkhkjlfx2pvr9b-go-1.24.9/share/go/pkg/tool/linux_amd64/link: too many errors
error: builder for '/nix/store/20y7x12srnrbd9dmg9pfhdhqcgblkc2k-wireguard-go-static-x86_64-unknown-linux-musl-0-unstable-2023-12-11.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/n5r17wh207wq7xw9lamwciyaifc0xp96-runtime-env.drv' failed to build
make: *** [Makefile:3: default] Error 100
```
