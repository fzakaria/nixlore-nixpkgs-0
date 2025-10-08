From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersions.nix_2_32: init at 2.32.0
Date: Wed, 08 Oct 2025 21:17:59 +0000
Message-ID: <449668.c3383270892@nixpkgs.nixlore.dev>
In-Reply-To: <449668@nixpkgs.nixlore.dev>
References: <449668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449668#issuecomment-3383270892
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this version regressed in CA-derivations handling quite a bit. It can't build `stdenv`:

```
$ nix build -f. gnum4 --arg config '{ contentAddressedByDefault = true; }'
error: getting status of '/nix/store/p7nqvdpvmlmhkhlx01awlplvvk1nkmp8-bootstrap-stage0-glibc-bootstrapFiles.drv.chroot/root/nix/store/ygkr8vyp8l40kzlx75sn5kg7xrcwp7f0-bootstrap-stage0-glibc-bootstrapFiles': No such file or directory

$ nix --version
nix (Nix) 2.32.0+1
```

Rolling back to `2.31.2` works as expected:

```
$ nix build -f. gnum4 --arg config '{ contentAddressedByDefault = true; }'
[2/50/181 built, 0.0 MiB DL] building mpfr-4.2.2 (checkPhase): gcc -DHAVE_STDIO_H=1 -DHAVE_INTTYPES_H=1 -DHAVE_STDINT_H=1 -DLT_OBJDIR=\".libs/\" -DHAVE_LITTLE_ENDIAN=1 -DHAVE_CLOCK_GETTIME=1 -DHAVE_LOCALE_H=1 -DH
...
# built 50 packages successfully

$ nix --version
nix (Nix) 2.31.2+1
```
