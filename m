From: "mhutter" <mhutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: google-cloud-sdk: 548 fails to build with `withExtraComponents`
Date: Sat, 06 Dec 2025 11:55:57 +0000
Message-ID: <468388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468388
X-GitHub-Login: mhutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

After ##467440 (cc @Djabx), when trying to build the latest `google-cloud-sdk` with the `gke-gcloud-auth-plugin` enabled, the bundled python3 fails to build.


### Steps to reproduce

`flake.nix`:

```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  outputs =
    { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      devShell."${system}" = pkgs.mkShell {
        packages = with pkgs; [
          (google-cloud-sdk.withExtraComponents (
            with pkgs.google-cloud-sdk.components; [ gke-gcloud-auth-plugin ]
          ))
        ];
      };
    };
}
```

### Expected behaviour

The package builds as before

### Screenshots

_No response_

### Relevant log output

```console
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7
shrinking /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/lib/libpython3.13.so.1.0
shrinking /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/lib/libpython3.so
shrinking /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/lib/libpython3.13.so
shrinking /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/lib/python3.13/config-3.13-x86_64-linux-gnu/python.o
patchelf: wrong ELF type
shrinking /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/lib/python3.13/site-packages/cryptography/hazmat/bindings/_rust.abi3.so
shrinking /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/lib/python3.13/site-packages/crcmod/_crcfunext.cpython-313-x86_64-linux-gnu.so
shrinking /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/lib/python3.13/site-packages/_cffi_backend.cpython-313-x86_64-linux-gnu.so
shrinking /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/lib/python3.13/site-packages/cffi.libs/libffi-af4ed708.so.6.0.1
shrinking /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/lib/python3.13/site-packages/grpc/_cython/cygrpc.cpython-313-x86_64-linux-gnu.so
shrinking /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/lib/python3.13/site-packages/google_crc32c/_crc32c.cpython-313-x86_64-linux-gnu.so
shrinking /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/lib/python3.13/site-packages/google_crc32c.libs/libcrc32c-7ebc40c5.so.1.1.0
shrinking /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/lib/python3.13/lib-dynload/_tkinter.cpython-313-x86_64-linux-gnu.so
shrinking /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/lib/python3.13/lib-dynload/_ctypes_test.cpython-313-x86_64-linux-gnu.so
shrinking /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/bin/python3
shrinking /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/bin/python
shrinking /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/bin/python3.13
checking for references to /build/ in /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7...
patchelf: wrong ELF type
patching script interpreter paths in /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7
/nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/lib/python3.13/config-3.13-x86_64-linux-gnu/python-config.py: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
/nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/lib/python3.13/config-3.13-x86_64-linux-gnu/makesetup: interpreter directive changed from "#! /bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
/nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/lib/python3.13/config-3.13-x86_64-linux-gnu/install-sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
/nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/lib/python3.13/ctypes/macholib/fetch_macholib: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
/nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/bin/pip3.13: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
/nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/bin/idle3: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
/nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/bin/idle3.13: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
/nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/bin/pip3: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
/nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/bin/pip: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
/nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/bin/python3-config: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
/nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/bin/pydoc3: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
/nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/bin/python3.13-config: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
/nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/bin/pydoc3.13: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
automatically fixing dependencies for ELF files
{'add_existing': True,
 'append_rpaths': [],
 'extra_args': [],
 'ignore_missing': [],
 'keep_libc': False,
 'libs': [PosixPath('/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib'),
          PosixPath('/nix/store/kzq78n13l8w24jn8bx4djj79k5j717f1-gcc-14.3.0/lib'),
          PosixPath('/nix/store/xm08aqdd7pxcdhm0ak6aqb1v7hw5q6ri-gcc-14.3.0-lib/lib'),
          PosixPath('/nix/store/2lcaqq9rs6mn2jlrcfk885pg72scnjcv-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/qrhfjdpb10snd6zpbijr902jfxl6m5hk-auto-patchelf-0-unstable-2024-08-14/lib'),
          PosixPath('/nix/store/l87z7vxm5gp0n21ddrlx4dmrrqg92a7w-binutils-wrapper-2.44/lib'),
          PosixPath('/nix/store/8q2582rd22xp8jlcg1xn1w219q5lx5xa-patchelf-0.15.2/lib'),
          PosixPath('/nix/store/l2xk4ac1wx9c95kpp8vymv9r9yn57fvh-update-autotools-gnu-config-scripts-hook/lib'),
          PosixPath('/nix/store/0y5xmdb7qfvimjwbq7ibg1xdgkgjwqng-no-broken-symlinks.sh/lib'),
          PosixPath('/nix/store/cv1d7p48379km6a85h4zp6kr86brh32q-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/85clx3b0xkdf58jn161iy80y5223ilbi-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/cmzya9irvxzlkh7lfy6i82gbp0saxqj3-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/x8c40nfigps493a07sdr2pm5s9j1cdc0-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/z7k98578dfzi6l3hsvbivzm7hfqlk0zc-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/pilsssjjdxvdphlg2h19p0bfx5q0jzkn-strip.sh/lib'),
          PosixPath('/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/lib'),
          PosixPath('/nix/store/xwydcyvlsa3cvssk0y5llgdhlhjvmqdm-binutils-wrapper-2.44/lib'),
          PosixPath('/nix/store/h4ml9ya2mlbqflw96z52595ymc18h0lq-libxcrypt-4.5.2/lib'),
          PosixPath('/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib'),
          PosixPath('/nix/store/kzq78n13l8w24jn8bx4djj79k5j717f1-gcc-14.3.0/lib'),
          PosixPath('/nix/store/xm08aqdd7pxcdhm0ak6aqb1v7hw5q6ri-gcc-14.3.0-lib/lib'),
          PosixPath('/nix/store/2lcaqq9rs6mn2jlrcfk885pg72scnjcv-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/qrhfjdpb10snd6zpbijr902jfxl6m5hk-auto-patchelf-0-unstable-2024-08-14/lib'),
          PosixPath('/nix/store/l87z7vxm5gp0n21ddrlx4dmrrqg92a7w-binutils-wrapper-2.44/lib'),
          PosixPath('/nix/store/8q2582rd22xp8jlcg1xn1w219q5lx5xa-patchelf-0.15.2/lib'),
          PosixPath('/nix/store/l2xk4ac1wx9c95kpp8vymv9r9yn57fvh-update-autotools-gnu-config-scripts-hook/lib'),
          PosixPath('/nix/store/0y5xmdb7qfvimjwbq7ibg1xdgkgjwqng-no-broken-symlinks.sh/lib'),
          PosixPath('/nix/store/cv1d7p48379km6a85h4zp6kr86brh32q-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/85clx3b0xkdf58jn161iy80y5223ilbi-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/cmzya9irvxzlkh7lfy6i82gbp0saxqj3-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/x8c40nfigps493a07sdr2pm5s9j1cdc0-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/z7k98578dfzi6l3hsvbivzm7hfqlk0zc-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/pilsssjjdxvdphlg2h19p0bfx5q0jzkn-strip.sh/lib'),
          PosixPath('/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/lib'),
          PosixPath('/nix/store/xwydcyvlsa3cvssk0y5llgdhlhjvmqdm-binutils-wrapper-2.44/lib'),
          PosixPath('/nix/store/h4ml9ya2mlbqflw96z52595ymc18h0lq-libxcrypt-4.5.2/lib')],
 'paths': [PosixPath('/nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7')],
 'recursive': True,
 'runtime_dependencies': []}
searching for dependencies of /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/lib/libpython3.13.so.1.0
searching for dependencies of /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/lib/libpython3.so
    $ORIGIN/../lib/libpython3.13.so.1.0 -> found: /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/lib
setting RPATH to: /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/lib
searching for dependencies of /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/lib/libpython3.13.so
setting interpreter of /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/bin/python3
searching for dependencies of /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/bin/python3
setting interpreter of /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/bin/python
searching for dependencies of /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/bin/python
setting interpreter of /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/bin/python3.13
searching for dependencies of /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/bin/python3.13
skipping /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/lib/python3.13/config-3.13-x86_64-linux-gnu/python.o because it contains no segment
searching for dependencies of /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/lib/python3.13/site-packages/_cffi_backend.cpython-313-x86_64-linux-gnu.so
    libffi-af4ed708.so.6.0.1 -> found: /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/lib/python3.13/site-packages/cffi.libs
setting RPATH to: /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/lib/python3.13/site-packages/cffi.libs
searching for dependencies of /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/lib/python3.13/lib-dynload/_tkinter.cpython-313-x86_64-linux-gnu.so
    libtcl8.6.so -> not found!
    libtk8.6.so -> not found!
searching for dependencies of /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/lib/python3.13/lib-dynload/_ctypes_test.cpython-313-x86_64-linux-gnu.so
searching for dependencies of /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/lib/python3.13/site-packages/crcmod/_crcfunext.cpython-313-x86_64-linux-gnu.so
searching for dependencies of /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/lib/python3.13/site-packages/cffi.libs/libffi-af4ed708.so.6.0.1
searching for dependencies of /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/lib/python3.13/site-packages/google_crc32c/_crc32c.cpython-313-x86_64-linux-gnu.so
    libcrc32c-7ebc40c5.so.1.1.0 -> found: /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/lib/python3.13/site-packages/google_crc32c.libs
setting RPATH to: /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/lib/python3.13/site-packages/google_crc32c.libs
searching for dependencies of /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/lib/python3.13/site-packages/google_crc32c.libs/libcrc32c-7ebc40c5.so.1.1.0
    libstdc++.so.6 -> found: /nix/store/xm08aqdd7pxcdhm0ak6aqb1v7hw5q6ri-gcc-14.3.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/shs2lyjm5yv7fmg4pwyvrlv9zr4macmv-gcc-14.3.0-libgcc/lib
setting RPATH to: /nix/store/xm08aqdd7pxcdhm0ak6aqb1v7hw5q6ri-gcc-14.3.0-lib/lib:/nix/store/shs2lyjm5yv7fmg4pwyvrlv9zr4macmv-gcc-14.3.0-libgcc/lib
searching for dependencies of /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/lib/python3.13/site-packages/grpc/_cython/cygrpc.cpython-313-x86_64-linux-gnu.so
    libstdc++.so.6 -> found: /nix/store/xm08aqdd7pxcdhm0ak6aqb1v7hw5q6ri-gcc-14.3.0-lib/lib
setting RPATH to: /nix/store/xm08aqdd7pxcdhm0ak6aqb1v7hw5q6ri-gcc-14.3.0-lib/lib
searching for dependencies of /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/lib/python3.13/site-packages/cryptography/hazmat/bindings/_rust.abi3.so
    libgcc_s.so.1 -> found: /nix/store/shs2lyjm5yv7fmg4pwyvrlv9zr4macmv-gcc-14.3.0-libgcc/lib
setting RPATH to: /nix/store/shs2lyjm5yv7fmg4pwyvrlv9zr4macmv-gcc-14.3.0-libgcc/lib
auto-patchelf: 2 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libtcl8.6.so wanted by /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/lib/python3.13/lib-dynload/_tkinter.cpython-313-x86_64-linux-gnu.so
error: auto-patchelf could not satisfy dependency libtk8.6.so wanted by /nix/store/nqk8ghf5rg7q87cn0zd5ifhl370ixzp0-bundled-python3-unix-linux-x86_64-3.13.7/google-cloud-sdk/platform/bundledpythonunix/lib/python3.13/lib-dynload/_tkinter.cpython-313-x86_64-linux-gnu.so
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.60, NixOS, 26.05 (Yarara), 26.05.20251202.f720de5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/rbsdwarmdfxfc1wkjkfv0z7h43fkk5yp-source`

### Notify maintainers

@iAmMrinal0 @marcusramberg @pradyuman @stephenmw @zimbatm @ryan4yin

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/468388
