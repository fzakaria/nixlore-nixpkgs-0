From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmicrohttpd: drop libgcrypt
Date: Wed, 16 Sep 2026 03:12:16 +0000
Message-ID: <563739.r5218131988@nixpkgs.nixlore.dev>
In-Reply-To: <563739@nixpkgs.nixlore.dev>
References: <563739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563739#pullrequestreview-5218131988
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

seems correct to us (disclaimer: we're the ones who brought this up in matrix, so call this a +½)

we have *not* traced the history of why this dependency existed in detail. from what we've gathered, gcrypt was used to augment gnutls for certain forms of tls support, but this need had been obsoleted in "new" gnutls versions, where "new" was in 2017 standards. reading through the gnutls initialization code in libmicrohttpd, all of it seems to work with not having gcrypt just fine.

other distros are not building libmicrohttpd against libgcrypt either. for a few examples, see:
- arch: https://gitlab.archlinux.org/archlinux/packaging/packages/libmicrohttpd/-/blob/664d951bda570500fb90cfa7c09c6cf9e9a6ff40/PKGBUILD#L14 links against glibc and gnutls only
- debian: https://packages.debian.org/trixie/libmicrohttpd-dev has linking against gnutls, but not gcrypt
- fedora: https://src.fedoraproject.org/rpms/libmicrohttpd/blob/c6d7f1a23d462a2ba3535b6dfd776300c46838ed/f/libmicrohttpd.spec#_16 does not have gcrypt listed as BuildRequires

this also doesn't appear to be used as a dependency at all as is. running `diffoscope` on all outputs of `libmicrohttpd` before and after this pr shows no differences in the outputs (other than self-references of libmicrohttpd to libmicrohttpd changing store paths).

diffoscope outputs
```
whispers@moonrise ~> diffoscope /nix/store/dqjwy6ba5j258cg3c33gi10x74rkyixv-libmicrohttpd-1.0.10 /nix/store/v1r68wvcamxbbr8f17qk2xc5299y66ph-libmicrohttpd-1.0.10
--- /nix/store/dqjwy6ba5j258cg3c33gi10x74rkyixv-libmicrohttpd-1.0.10
+++ /nix/store/v1r68wvcamxbbr8f17qk2xc5299y66ph-libmicrohttpd-1.0.10
│   --- /nix/store/dqjwy6ba5j258cg3c33gi10x74rkyixv-libmicrohttpd-1.0.10/lib
├── +++ /nix/store/v1r68wvcamxbbr8f17qk2xc5299y66ph-libmicrohttpd-1.0.10/lib
│ │   --- /nix/store/dqjwy6ba5j258cg3c33gi10x74rkyixv-libmicrohttpd-1.0.10/lib/libmicrohttpd.la
│ ├── +++ /nix/store/v1r68wvcamxbbr8f17qk2xc5299y66ph-libmicrohttpd-1.0.10/lib/libmicrohttpd.la
│ │ @@ -34,8 +34,8 @@
│ │  shouldnotlink=no
│ │
│ │  # Files to dlopen/dlpreopen
│ │  dlopen=''
│ │  dlpreopen=''
│ │
│ │  # Directory that this library needs to be installed in:
│ │ +libdir='/nix/store/v1r68wvcamxbbr8f17qk2xc5299y66ph-libmicrohttpd-1.0.10/lib'
│ │ -libdir='/nix/store/dqjwy6ba5j258cg3c33gi10x74rkyixv-libmicrohttpd-1.0.10/lib'
whispers@moonrise ~ [1]> diffoscope /nix/store/325wmyz174jnxby88vnc0jbycd51a4hp-libmicrohttpd-1.0.10-dev /nix/store/57r2alv5rcbki1idjgxl3d6gmv35mmf3-libmicrohttpd-1.0.10-dev
--- /nix/store/325wmyz174jnxby88vnc0jbycd51a4hp-libmicrohttpd-1.0.10-dev
+++ /nix/store/57r2alv5rcbki1idjgxl3d6gmv35mmf3-libmicrohttpd-1.0.10-dev
│   --- /nix/store/325wmyz174jnxby88vnc0jbycd51a4hp-libmicrohttpd-1.0.10-dev/lib
├── +++ /nix/store/57r2alv5rcbki1idjgxl3d6gmv35mmf3-libmicrohttpd-1.0.10-dev/lib
│ │   --- /nix/store/325wmyz174jnxby88vnc0jbycd51a4hp-libmicrohttpd-1.0.10-dev/lib/pkgconfig
│ ├── +++ /nix/store/57r2alv5rcbki1idjgxl3d6gmv35mmf3-libmicrohttpd-1.0.10-dev/lib/pkgconfig
│ │ │   --- /nix/store/325wmyz174jnxby88vnc0jbycd51a4hp-libmicrohttpd-1.0.10-dev/lib/pkgconfig/libmicrohttpd.pc
│ │ ├── +++ /nix/store/57r2alv5rcbki1idjgxl3d6gmv35mmf3-libmicrohttpd-1.0.10-dev/lib/pkgconfig/libmicrohttpd.pc
│ │ │ @@ -1,11 +1,11 @@
│ │ │ -prefix=/nix/store/dqjwy6ba5j258cg3c33gi10x74rkyixv-libmicrohttpd-1.0.10
│ │ │ +prefix=/nix/store/v1r68wvcamxbbr8f17qk2xc5299y66ph-libmicrohttpd-1.0.10
│ │ │  exec_prefix=${prefix}
│ │ │ -libdir=/nix/store/dqjwy6ba5j258cg3c33gi10x74rkyixv-libmicrohttpd-1.0.10/lib
│ │ │ -includedir=/nix/store/325wmyz174jnxby88vnc0jbycd51a4hp-libmicrohttpd-1.0.10-dev/include
│ │ │ +libdir=/nix/store/v1r68wvcamxbbr8f17qk2xc5299y66ph-libmicrohttpd-1.0.10/lib
│ │ │ +includedir=/nix/store/57r2alv5rcbki1idjgxl3d6gmv35mmf3-libmicrohttpd-1.0.10-dev/include
│ │ │
│ │ │  Name: libmicrohttpd
│ │ │  Description: A library for creating an embedded HTTP server
│ │ │  Version: 1.0.10
│ │ │  Requires:
│ │ │  Requires.private: gnutls
│ │ │  Conflicts:
│   --- /nix/store/325wmyz174jnxby88vnc0jbycd51a4hp-libmicrohttpd-1.0.10-dev/nix-support
├── +++ /nix/store/57r2alv5rcbki1idjgxl3d6gmv35mmf3-libmicrohttpd-1.0.10-dev/nix-support
│ │   --- /nix/store/325wmyz174jnxby88vnc0jbycd51a4hp-libmicrohttpd-1.0.10-dev/nix-support/propagated-build-inputs
│ ├── +++ /nix/store/57r2alv5rcbki1idjgxl3d6gmv35mmf3-libmicrohttpd-1.0.10-dev/nix-support/propagated-build-inputs
│ │ @@ -1 +1 @@
│ │ + /nix/store/v1r68wvcamxbbr8f17qk2xc5299y66ph-libmicrohttpd-1.0.10
│ │ - /nix/store/dqjwy6ba5j258cg3c33gi10x74rkyixv-libmicrohttpd-1.0.10
whispers@moonrise ~ [1]> diffoscope /nix/store/xflmp8nbqmvrjrcxfwq59swi7n33bwa4-libmicrohttpd-1.0.10-devdoc /nix/store/xrn94ia7h8hh983dzhb5gn8ifyma0wmz-libmicrohttpd-1.0.10-devdoc
whispers@moonrise ~> diffoscope /nix/store/zx5xmd49bamjf4qqnmdw6mrn3ghj4fps-libmicrohttpd-1.0.10-info /nix/store/3gi7ggkcsjwiyv31jkfgr1ifad0x3pzc-libmicrohttpd-1.0.10-info
whispers@moonrise ~>
```
also, less conclusive, but this was the status even before this pr:
```
whispers@moonrise ~/c/n/secondary> nix why-depends .#libmicrohttpd .#libgcrypt
'path:/home/whispers/code/nixpkgs/secondary#libmicrohttpd' does not depend on 'path:/home/whispers/code/nixpkgs/secondary#libgcrypt'
```
thus, it does not seem like this being removed actually affects the outputs, and so this shouldn't break anything.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
