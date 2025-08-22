From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] cudaPackages_{11,12_0,12_1,12_2,12_3,12_4,12_5}: drop
Date: Fri, 22 Aug 2025 08:40:18 +0000
Message-ID: <434827.c3213569788@nixpkgs.nixlore.dev>
In-Reply-To: <434827@nixpkgs.nixlore.dev>
References: <434827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434827#issuecomment-3213569788
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If cupy and cudatoolkit-legacy-runfile are failing on master then I’m fine with merging this.

* cudatoolkit-legacy-runfile is broken on master - https://hydra.nix-community.org/eval/562131?filter=legacy-runfile&compare=561203&full=
* cupy is only broken for python 3.13; for python 3.12 it builds

with this PR cupy fails because libcutensor is broken:

```
error: builder for '/nix/store/dbg7d1apyyvlz93s47ys1ph90gphpvnb-libcutensor-2.1.0.9.drv' failed with exit code 1;
       last 20 log lines:
       > structuredAttrs is enabled
       > Sourcing auto-add-driver-runpath-hook
       > Using autoAddDriverRunpath
       > Sourcing fix-elf-files.sh
       > Sourcing mark-for-cudatoolkit-root-hook
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/pnxszm8gn3fh7d84xa6gvmvq6dw829vl-libcutensor-linux-x86_64-2.1.0.9-archive.tar.xz
       > source root is libcutensor-linux-x86_64-2.1.0.9-archive
       > setting SOURCE_DATE_EPOCH to timestamp 1737023194 of file "libcutensor-linux-x86_64-2.1.0.9-archive/lib/12/libcutensorMg.so.2.1.0"
       > unpackPhase completed in 32 seconds
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: installPhase
       > libcutensor: 'lib/12.8' does not exist, only found:
       > lib/11
       > lib/11.0
       > lib/12
       > This release might not support your CUDA version
```
