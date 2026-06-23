From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: diffoscope
Date: Tue, 23 Jun 2026 15:43:40 +0000
Message-ID: <527249.c4780899667@nixpkgs.nixlore.dev>
In-Reply-To: <527249@nixpkgs.nixlore.dev>
References: <527249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527249#issuecomment-4780899667
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While trying to upgrade a0374025a863d007d98e3297f6aa46cc3141c2f0...34268251cf5547d39063f2c5ea9a196246f7f3a6 I also get build errors, but they seem to be a bit different:
```console
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/va6hz1ghpralvmz3akgqqz46iz5pwgkp-diffoscope-318.tar.bz2
source root is diffoscope-318
setting SOURCE_DATE_EPOCH to timestamp 1777666244 of file "diffoscope-318/tests/utils/versions.py"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/k3rsi5di3hg85jkachv8fbkmdjvdkjix-ignore_links.patch
patching file diffoscope/comparators/directory.py
Hunk #1 succeeded at 60 (offset -17 lines).
Hunk #2 succeeded at 70 (offset -17 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
/nix/store/x72ryd1ff4xw1p92szk0cjyp53gph00y-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/dist.py:765: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: GNU General Public License v3 or later (GPLv3+)

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running egg_info
creating diffoscope.egg-info
writing diffoscope.egg-info/PKG-INFO
writing dependency_links to diffoscope.egg-info/dependency_links.txt
writing entry points to diffoscope.egg-info/entry_points.txt
writing requirements to diffoscope.egg-info/requires.txt
writing top-level names to diffoscope.egg-info/top_level.txt
writing manifest file 'diffoscope.egg-info/SOURCES.txt'
reading manifest file 'diffoscope.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'COPYING'
writing manifest file 'diffoscope.egg-info/SOURCES.txt'
* Building wheel...
/nix/store/x72ryd1ff4xw1p92szk0cjyp53gph00y-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/dist.py:765: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: GNU General Public License v3 or later (GPLv3+)

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running bdist_wheel
running build
running build_py
creating build/lib/diffoscope
copying diffoscope/__init__.py -> build/lib/diffoscope
copying diffoscope/changes.py -> build/lib/diffoscope
copying diffoscope/config.py -> build/lib/diffoscope
copying diffoscope/diff.py -> build/lib/diffoscope
copying diffoscope/difference.py -> build/lib/diffoscope
copying diffoscope/environ.py -> build/lib/diffoscope
copying diffoscope/exc.py -> build/lib/diffoscope
copying diffoscope/excludes.py -> build/lib/diffoscope
copying diffoscope/external_tools.py -> build/lib/diffoscope
copying diffoscope/feeders.py -> build/lib/diffoscope
copying diffoscope/logging.py -> build/lib/diffoscope
copying diffoscope/main.py -> build/lib/diffoscope
copying diffoscope/path.py -> build/lib/diffoscope
copying diffoscope/profiling.py -> build/lib/diffoscope
copying diffoscope/progress.py -> build/lib/diffoscope
copying diffoscope/tempfiles.py -> build/lib/diffoscope
copying diffoscope/tools.py -> build/lib/diffoscope
copying diffoscope/utils.py -> build/lib/diffoscope
creating build/lib/diffoscope/comparators
copying diffoscope/comparators/__init__.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/android.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/apk.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/ar.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/arsc.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/asar.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/berkeley_db.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/binary.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/binwalk.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/bzip2.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/cbfs.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/cpio.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/deb.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/debian.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/debian_fallback.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/decompile.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/device.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/dex.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/docx.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/dtb.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/elf.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/ffprobe.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/fit.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/fontconfig.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/fonts.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/fsimage.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/gettext.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/gif.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/git.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/gnumeric.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/gzip.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/haskell.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/hdf.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/html.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/icc.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/image.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/ipk.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/iso9660.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/java.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/javascript.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/json.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/kbx.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/llvm.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/lz4.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/lzip.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/lzma.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/macho.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/missing_file.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/mono.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/ocaml.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/odt.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/ogg.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/openssh.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/openssl.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/pcap.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/pdf.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/pe32.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/pgp.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/png.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/ppu.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/ps.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/python.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/rdata.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/rpm.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/rpm_fallback.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/rust.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/sevenz.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/socket_or_fifo.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/sphinx.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/sqlite.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/squashfs.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/symlink.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/tar.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/text.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/uimage.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/uki.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/vmlinuz.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/wasm.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/xar.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/xml.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/xmlb.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/xsb.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/xz.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/zip.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/zst.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/directory.py -> build/lib/diffoscope/comparators
creating build/lib/diffoscope/presenters
copying diffoscope/presenters/__init__.py -> build/lib/diffoscope/presenters
copying diffoscope/presenters/formats.py -> build/lib/diffoscope/presenters
copying diffoscope/presenters/icon.py -> build/lib/diffoscope/presenters
copying diffoscope/presenters/json.py -> build/lib/diffoscope/presenters
copying diffoscope/presenters/markdown.py -> build/lib/diffoscope/presenters
copying diffoscope/presenters/restructuredtext.py -> build/lib/diffoscope/presenters
copying diffoscope/presenters/text.py -> build/lib/diffoscope/presenters
copying diffoscope/presenters/utils.py -> build/lib/diffoscope/presenters
creating build/lib/diffoscope/readers
copying diffoscope/readers/__init__.py -> build/lib/diffoscope/readers
copying diffoscope/readers/json.py -> build/lib/diffoscope/readers
copying diffoscope/readers/utils.py -> build/lib/diffoscope/readers
creating build/lib/diffoscope/comparators/utils
copying diffoscope/comparators/utils/__init__.py -> build/lib/diffoscope/comparators/utils
copying diffoscope/comparators/utils/archive.py -> build/lib/diffoscope/comparators/utils
copying diffoscope/comparators/utils/command.py -> build/lib/diffoscope/comparators/utils
copying diffoscope/comparators/utils/compare.py -> build/lib/diffoscope/comparators/utils
copying diffoscope/comparators/utils/container.py -> build/lib/diffoscope/comparators/utils
copying diffoscope/comparators/utils/file.py -> build/lib/diffoscope/comparators/utils
copying diffoscope/comparators/utils/fuzzy.py -> build/lib/diffoscope/comparators/utils
copying diffoscope/comparators/utils/libarchive.py -> build/lib/diffoscope/comparators/utils
copying diffoscope/comparators/utils/operation.py -> build/lib/diffoscope/comparators/utils
copying diffoscope/comparators/utils/specialize.py -> build/lib/diffoscope/comparators/utils
creating build/lib/diffoscope/presenters/html
copying diffoscope/presenters/html/__init__.py -> build/lib/diffoscope/presenters/html
copying diffoscope/presenters/html/html.py -> build/lib/diffoscope/presenters/html
copying diffoscope/presenters/html/templates.py -> build/lib/diffoscope/presenters/html
creating build/lib/diffoscope/scripts
copying diffoscope/scripts/extract-vmlinux -> build/lib/diffoscope/scripts
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/diffoscope
copying build/lib/diffoscope/__init__.py -> build/bdist.linux-x86_64/wheel/./diffoscope
copying build/lib/diffoscope/changes.py -> build/bdist.linux-x86_64/wheel/./diffoscope
copying build/lib/diffoscope/config.py -> build/bdist.linux-x86_64/wheel/./diffoscope
copying build/lib/diffoscope/diff.py -> build/bdist.linux-x86_64/wheel/./diffoscope
copying build/lib/diffoscope/difference.py -> build/bdist.linux-x86_64/wheel/./diffoscope
copying build/lib/diffoscope/environ.py -> build/bdist.linux-x86_64/wheel/./diffoscope
copying build/lib/diffoscope/exc.py -> build/bdist.linux-x86_64/wheel/./diffoscope
copying build/lib/diffoscope/excludes.py -> build/bdist.linux-x86_64/wheel/./diffoscope
copying build/lib/diffoscope/external_tools.py -> build/bdist.linux-x86_64/wheel/./diffoscope
copying build/lib/diffoscope/feeders.py -> build/bdist.linux-x86_64/wheel/./diffoscope
copying build/lib/diffoscope/logging.py -> build/bdist.linux-x86_64/wheel/./diffoscope
copying build/lib/diffoscope/main.py -> build/bdist.linux-x86_64/wheel/./diffoscope
copying build/lib/diffoscope/path.py -> build/bdist.linux-x86_64/wheel/./diffoscope
copying build/lib/diffoscope/profiling.py -> build/bdist.linux-x86_64/wheel/./diffoscope
copying build/lib/diffoscope/progress.py -> build/bdist.linux-x86_64/wheel/./diffoscope
copying build/lib/diffoscope/tempfiles.py -> build/bdist.linux-x86_64/wheel/./diffoscope
copying build/lib/diffoscope/tools.py -> build/bdist.linux-x86_64/wheel/./diffoscope
copying build/lib/diffoscope/utils.py -> build/bdist.linux-x86_64/wheel/./diffoscope
creating build/bdist.linux-x86_64/wheel/diffoscope/comparators
copying build/lib/diffoscope/comparators/__init__.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/android.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/apk.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/ar.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/arsc.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/asar.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/berkeley_db.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/binary.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/binwalk.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/bzip2.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/cbfs.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/cpio.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/deb.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/debian.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/debian_fallback.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/decompile.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/device.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/dex.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/docx.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/dtb.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/elf.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/ffprobe.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/fit.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/fontconfig.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/fonts.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/fsimage.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/gettext.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/gif.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/git.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/gnumeric.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/gzip.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/haskell.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/hdf.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/html.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/icc.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/image.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/ipk.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/iso9660.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/java.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/javascript.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/json.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/kbx.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/llvm.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/lz4.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/lzip.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/lzma.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/macho.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/missing_file.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/mono.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/ocaml.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/odt.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/ogg.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/openssh.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/openssl.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/pcap.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/pdf.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/pe32.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/pgp.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/png.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/ppu.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/ps.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/python.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/rdata.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/rpm.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/rpm_fallback.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/rust.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/sevenz.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/socket_or_fifo.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/sphinx.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/sqlite.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/squashfs.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/symlink.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/tar.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/text.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/uimage.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/uki.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/vmlinuz.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/wasm.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/xar.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/xml.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/xmlb.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/xsb.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/xz.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/zip.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/zst.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/directory.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators
creating build/bdist.linux-x86_64/wheel/diffoscope/comparators/utils
copying build/lib/diffoscope/comparators/utils/__init__.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators/utils
copying build/lib/diffoscope/comparators/utils/archive.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators/utils
copying build/lib/diffoscope/comparators/utils/command.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators/utils
copying build/lib/diffoscope/comparators/utils/compare.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators/utils
copying build/lib/diffoscope/comparators/utils/container.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators/utils
copying build/lib/diffoscope/comparators/utils/file.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators/utils
copying build/lib/diffoscope/comparators/utils/fuzzy.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators/utils
copying build/lib/diffoscope/comparators/utils/libarchive.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators/utils
copying build/lib/diffoscope/comparators/utils/operation.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators/utils
copying build/lib/diffoscope/comparators/utils/specialize.py -> build/bdist.linux-x86_64/wheel/./diffoscope/comparators/utils
creating build/bdist.linux-x86_64/wheel/diffoscope/presenters
copying build/lib/diffoscope/presenters/__init__.py -> build/bdist.linux-x86_64/wheel/./diffoscope/presenters
copying build/lib/diffoscope/presenters/formats.py -> build/bdist.linux-x86_64/wheel/./diffoscope/presenters
copying build/lib/diffoscope/presenters/icon.py -> build/bdist.linux-x86_64/wheel/./diffoscope/presenters
copying build/lib/diffoscope/presenters/json.py -> build/bdist.linux-x86_64/wheel/./diffoscope/presenters
copying build/lib/diffoscope/presenters/markdown.py -> build/bdist.linux-x86_64/wheel/./diffoscope/presenters
copying build/lib/diffoscope/presenters/restructuredtext.py -> build/bdist.linux-x86_64/wheel/./diffoscope/presenters
copying build/lib/diffoscope/presenters/text.py -> build/bdist.linux-x86_64/wheel/./diffoscope/presenters
copying build/lib/diffoscope/presenters/utils.py -> build/bdist.linux-x86_64/wheel/./diffoscope/presenters
creating build/bdist.linux-x86_64/wheel/diffoscope/presenters/html
copying build/lib/diffoscope/presenters/html/__init__.py -> build/bdist.linux-x86_64/wheel/./diffoscope/presenters/html
copying build/lib/diffoscope/presenters/html/html.py -> build/bdist.linux-x86_64/wheel/./diffoscope/presenters/html
copying build/lib/diffoscope/presenters/html/templates.py -> build/bdist.linux-x86_64/wheel/./diffoscope/presenters/html
creating build/bdist.linux-x86_64/wheel/diffoscope/readers
copying build/lib/diffoscope/readers/__init__.py -> build/bdist.linux-x86_64/wheel/./diffoscope/readers
copying build/lib/diffoscope/readers/json.py -> build/bdist.linux-x86_64/wheel/./diffoscope/readers
copying build/lib/diffoscope/readers/utils.py -> build/bdist.linux-x86_64/wheel/./diffoscope/readers
creating build/bdist.linux-x86_64/wheel/diffoscope/scripts
copying build/lib/diffoscope/scripts/extract-vmlinux -> build/bdist.linux-x86_64/wheel/./diffoscope/scripts
running install_egg_info
running egg_info
writing diffoscope.egg-info/PKG-INFO
writing dependency_links to diffoscope.egg-info/dependency_links.txt
writing entry points to diffoscope.egg-info/entry_points.txt
writing requirements to diffoscope.egg-info/requires.txt
writing top-level names to diffoscope.egg-info/top_level.txt
reading manifest file 'diffoscope.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'COPYING'
writing manifest file 'diffoscope.egg-info/SOURCES.txt'
Copying diffoscope.egg-info to build/bdist.linux-x86_64/wheel/./diffoscope-318-py3.13.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/diffoscope-318.dist-info/WHEEL
creating '/build/diffoscope-318/dist/.tmp-rvkzmrog/diffoscope-318-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'diffoscope/__init__.py'
adding 'diffoscope/changes.py'
adding 'diffoscope/config.py'
adding 'diffoscope/diff.py'
adding 'diffoscope/difference.py'
adding 'diffoscope/environ.py'
adding 'diffoscope/exc.py'
adding 'diffoscope/excludes.py'
adding 'diffoscope/external_tools.py'
adding 'diffoscope/feeders.py'
adding 'diffoscope/logging.py'
adding 'diffoscope/main.py'
adding 'diffoscope/path.py'
adding 'diffoscope/profiling.py'
adding 'diffoscope/progress.py'
adding 'diffoscope/tempfiles.py'
adding 'diffoscope/tools.py'
adding 'diffoscope/utils.py'
adding 'diffoscope/comparators/__init__.py'
adding 'diffoscope/comparators/android.py'
adding 'diffoscope/comparators/apk.py'
adding 'diffoscope/comparators/ar.py'
adding 'diffoscope/comparators/arsc.py'
adding 'diffoscope/comparators/asar.py'
adding 'diffoscope/comparators/berkeley_db.py'
adding 'diffoscope/comparators/binary.py'
adding 'diffoscope/comparators/binwalk.py'
adding 'diffoscope/comparators/bzip2.py'
adding 'diffoscope/comparators/cbfs.py'
adding 'diffoscope/comparators/cpio.py'
adding 'diffoscope/comparators/deb.py'
adding 'diffoscope/comparators/debian.py'
adding 'diffoscope/comparators/debian_fallback.py'
adding 'diffoscope/comparators/decompile.py'
adding 'diffoscope/comparators/device.py'
adding 'diffoscope/comparators/dex.py'
adding 'diffoscope/comparators/directory.py'
adding 'diffoscope/comparators/docx.py'
adding 'diffoscope/comparators/dtb.py'
adding 'diffoscope/comparators/elf.py'
adding 'diffoscope/comparators/ffprobe.py'
adding 'diffoscope/comparators/fit.py'
adding 'diffoscope/comparators/fontconfig.py'
adding 'diffoscope/comparators/fonts.py'
adding 'diffoscope/comparators/fsimage.py'
adding 'diffoscope/comparators/gettext.py'
adding 'diffoscope/comparators/gif.py'
adding 'diffoscope/comparators/git.py'
adding 'diffoscope/comparators/gnumeric.py'
adding 'diffoscope/comparators/gzip.py'
adding 'diffoscope/comparators/haskell.py'
adding 'diffoscope/comparators/hdf.py'
adding 'diffoscope/comparators/html.py'
adding 'diffoscope/comparators/icc.py'
adding 'diffoscope/comparators/image.py'
adding 'diffoscope/comparators/ipk.py'
adding 'diffoscope/comparators/iso9660.py'
adding 'diffoscope/comparators/java.py'
adding 'diffoscope/comparators/javascript.py'
adding 'diffoscope/comparators/json.py'
adding 'diffoscope/comparators/kbx.py'
adding 'diffoscope/comparators/llvm.py'
adding 'diffoscope/comparators/lz4.py'
adding 'diffoscope/comparators/lzip.py'
adding 'diffoscope/comparators/lzma.py'
adding 'diffoscope/comparators/macho.py'
adding 'diffoscope/comparators/missing_file.py'
adding 'diffoscope/comparators/mono.py'
adding 'diffoscope/comparators/ocaml.py'
adding 'diffoscope/comparators/odt.py'
adding 'diffoscope/comparators/ogg.py'
adding 'diffoscope/comparators/openssh.py'
adding 'diffoscope/comparators/openssl.py'
adding 'diffoscope/comparators/pcap.py'
adding 'diffoscope/comparators/pdf.py'
adding 'diffoscope/comparators/pe32.py'
adding 'diffoscope/comparators/pgp.py'
adding 'diffoscope/comparators/png.py'
adding 'diffoscope/comparators/ppu.py'
adding 'diffoscope/comparators/ps.py'
adding 'diffoscope/comparators/python.py'
adding 'diffoscope/comparators/rdata.py'
adding 'diffoscope/comparators/rpm.py'
adding 'diffoscope/comparators/rpm_fallback.py'
adding 'diffoscope/comparators/rust.py'
adding 'diffoscope/comparators/sevenz.py'
adding 'diffoscope/comparators/socket_or_fifo.py'
adding 'diffoscope/comparators/sphinx.py'
adding 'diffoscope/comparators/sqlite.py'
adding 'diffoscope/comparators/squashfs.py'
adding 'diffoscope/comparators/symlink.py'
adding 'diffoscope/comparators/tar.py'
adding 'diffoscope/comparators/text.py'
adding 'diffoscope/comparators/uimage.py'
adding 'diffoscope/comparators/uki.py'
adding 'diffoscope/comparators/vmlinuz.py'
adding 'diffoscope/comparators/wasm.py'
adding 'diffoscope/comparators/xar.py'
adding 'diffoscope/comparators/xml.py'
adding 'diffoscope/comparators/xmlb.py'
adding 'diffoscope/comparators/xsb.py'
adding 'diffoscope/comparators/xz.py'
adding 'diffoscope/comparators/zip.py'
adding 'diffoscope/comparators/zst.py'
adding 'diffoscope/comparators/utils/__init__.py'
adding 'diffoscope/comparators/utils/archive.py'
adding 'diffoscope/comparators/utils/command.py'
adding 'diffoscope/comparators/utils/compare.py'
adding 'diffoscope/comparators/utils/container.py'
adding 'diffoscope/comparators/utils/file.py'
adding 'diffoscope/comparators/utils/fuzzy.py'
adding 'diffoscope/comparators/utils/libarchive.py'
adding 'diffoscope/comparators/utils/operation.py'
adding 'diffoscope/comparators/utils/specialize.py'
adding 'diffoscope/presenters/__init__.py'
adding 'diffoscope/presenters/formats.py'
adding 'diffoscope/presenters/icon.py'
adding 'diffoscope/presenters/json.py'
adding 'diffoscope/presenters/markdown.py'
adding 'diffoscope/presenters/restructuredtext.py'
adding 'diffoscope/presenters/text.py'
adding 'diffoscope/presenters/utils.py'
adding 'diffoscope/presenters/html/__init__.py'
adding 'diffoscope/presenters/html/html.py'
adding 'diffoscope/presenters/html/templates.py'
adding 'diffoscope/readers/__init__.py'
adding 'diffoscope/readers/json.py'
adding 'diffoscope/readers/utils.py'
adding 'diffoscope/scripts/extract-vmlinux'
adding 'diffoscope-318.dist-info/licenses/COPYING'
adding 'diffoscope-318.dist-info/METADATA'
adding 'diffoscope-318.dist-info/WHEEL'
adding 'diffoscope-318.dist-info/entry_points.txt'
adding 'diffoscope-318.dist-info/top_level.txt'
adding 'diffoscope-318.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built diffoscope-318-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for diffoscope-318-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed diffoscope-318-py3-none-any.whl
make: Entering directory '/build/diffoscope-318/doc'
{ cat diffoscope.h2m.0; cat ../README.rst | \
  sed -e '/^\.\. raw:: /d' -e '/^\.\. image:: /d' -e '/ :target: /d' | tee out.txt | \
  rst2man -q --no-doc-title | \
  sed -e 's,^ \\- ,,' -e 's,^\[,\\[char91],g' -e 's,\.TH *"" "" "",,g' \
      -e 's,bin/diffoscope,diffoscope,g' \
      -e 's,\.SH \(.*\),[\1],g' -e 's,\[diffoscope\],[DESCRIPTION],gi'; } > "diffoscope.h2m"
help2man --version-string=$(cd .. && python3 setup.py -V) /nix/store/qvivfpqad4fnwychad8454ki8x0m2mvc-diffoscope-318/bin/diffoscope -N --include="diffoscope.h2m" | \
  sed -e '/end_of_description_header/,/positional arguments/{d}' > "diffoscope.1"
/nix/store/x72ryd1ff4xw1p92szk0cjyp53gph00y-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/dist.py:765: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: GNU General Public License v3 or later (GPLv3+)

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
make: Leaving directory '/build/diffoscope-318/doc'
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/qvivfpqad4fnwychad8454ki8x0m2mvc-diffoscope-318
checking for references to /build/ in /nix/store/qvivfpqad4fnwychad8454ki8x0m2mvc-diffoscope-318...
patching script interpreter paths in /nix/store/qvivfpqad4fnwychad8454ki8x0m2mvc-diffoscope-318
stripping (with command strip and flags -S -p) in  /nix/store/qvivfpqad4fnwychad8454ki8x0m2mvc-diffoscope-318/lib /nix/store/qvivfpqad4fnwychad8454ki8x0m2mvc-diffoscope-318/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/x5b5wz0caa2d10p263dr1b76g16w8jam-diffoscope-318-man
checking for references to /build/ in /nix/store/x5b5wz0caa2d10p263dr1b76g16w8jam-diffoscope-318-man...
gzipping man pages under /nix/store/x5b5wz0caa2d10p263dr1b76g16w8jam-diffoscope-318-man/share/man/
patching script interpreter paths in /nix/store/x5b5wz0caa2d10p263dr1b76g16w8jam-diffoscope-318-man
shrinking RPATHs of ELF executables and libraries in /nix/store/c1sqwxysb51f43xq6l9i3g8hkwhazxa0-diffoscope-318-dist
checking for references to /build/ in /nix/store/c1sqwxysb51f43xq6l9i3g8hkwhazxa0-diffoscope-318-dist...
patching script interpreter paths in /nix/store/c1sqwxysb51f43xq6l9i3g8hkwhazxa0-diffoscope-318-dist
Rewriting #!/nix/store/l9k0anq0z7zz81zcwy035jfwap9ga6rl-python3-3.13.13/bin/python3.13 to #!/nix/store/l9k0anq0z7zz81zcwy035jfwap9ga6rl-python3-3.13.13
wrapping `/nix/store/qvivfpqad4fnwychad8454ki8x0m2mvc-diffoscope-318/bin/diffoscope'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_sbin_added_to_path\)\ and\ not\ \(test_diff_meta\)\ and\ not\ \(test_diff_meta2\)\ and\ not\ \(test_item3_deflate_llvm_bitcode\)\ and\ not\ \(test_non_unicode_filename\) -vv
============================= test session starts ==============================
platform linux -- Python 3.13.13, pytest-9.0.3, pluggy-1.6.0 -- /nix/store/l9k0anq0z7zz81zcwy035jfwap9ga6rl-python3-3.13.13/bin/python3.13
cachedir: .pytest_cache
rootdir: /build/diffoscope-318
configfile: pytest.ini
collecting ... 
collecting 112 items                                                           
collecting 155 items                                                           
collecting 217 items                                                           
collecting 305 items                                                           
collecting 421 items                                                           
collecting 535 items                                                           
collected 789 items / 6 deselected / 783 selected                              

tests/comparators/test_android.py::test_identification PASSED            [  0%]
tests/comparators/test_android.py::test_no_differences PASSED            [  0%]
tests/comparators/test_android.py::test_diff PASSED                      [  0%]
tests/comparators/test_android.py::test_compare_non_existing PASSED      [  0%]
tests/comparators/test_apk.py::test_identification PASSED                [  0%]
tests/comparators/test_apk.py::test_no_differences PASSED                [  0%]
tests/comparators/test_apk.py::test_compare_non_existing SKIPPED         [  0%]
tests/comparators/test_apk.py::test_zipinfo SKIPPED (requires apktool)   [  1%]
tests/comparators/test_apk.py::test_android_manifest SKIPPED (requires
apktool)                                                                 [  1%]
tests/comparators/test_apk.py::test_apk_metadata_source SKIPPED          [  1%]
tests/comparators/test_apk.py::test_skip_undecoded_android_manifest SKIPPED [  1%]
tests/comparators/test_apk.py::test_no_android_manifest SKIPPED          [  1%]
tests/comparators/test_archive.py::test_compressed_content_name PASSED   [  1%]
tests/comparators/test_arsc.py::test_identification PASSED               [  1%]
tests/comparators/test_arsc.py::test_no_differences PASSED               [  1%]
tests/comparators/test_arsc.py::test_differences SKIPPED (requires
aapt2)                                                                   [  2%]
tests/comparators/test_arsc.py::test_compare_non_existing SKIPPED        [  2%]
tests/comparators/test_asar.py::test_identification PASSED               [  2%]
tests/comparators/test_asar.py::test_no_differences PASSED               [  2%]
tests/comparators/test_asar.py::test_text_file SKIPPED (requires asar)   [  2%]
tests/comparators/test_berkeley_db.py::test_identification PASSED        [  2%]
tests/comparators/test_berkeley_db.py::test_no_differences PASSED        [  2%]
tests/comparators/test_berkeley_db.py::test_diff PASSED                  [  2%]
tests/comparators/test_berkeley_db.py::test_diff6 SKIPPED (requires
db_dump >= 6.0; 5.3.28 detected)                                         [  3%]
tests/comparators/test_berkeley_db.py::test_compare_non_existing PASSED  [  3%]
tests/comparators/test_binary.py::test_same_content PASSED               [  3%]
tests/comparators/test_binary.py::test_not_same_content PASSED           [  3%]
tests/comparators/test_binary.py::test_guess_file_type PASSED            [  3%]
tests/comparators/test_binary.py::test_guess_encoding_binary PASSED      [  3%]
tests/comparators/test_binary.py::test_guess_encoding_ascii PASSED       [  3%]
tests/comparators/test_binary.py::test_guess_encoding_unicode PASSED     [  3%]
tests/comparators/test_binary.py::test_guess_encoding_iso8859 PASSED     [  4%]
tests/comparators/test_binary.py::test_no_differences_with_xxd PASSED    [  4%]
tests/comparators/test_binary.py::test_compare_with_xxd PASSED           [  4%]
tests/comparators/test_binary.py::test_compare_non_existing_with_xxd PASSED [  4%]
tests/comparators/test_binary.py::test_no_differences_without_xxd PASSED [  4%]
tests/comparators/test_binary.py::test_compare_without_xxd PASSED        [  4%]
tests/comparators/test_binary.py::test_with_compare_details PASSED       [  4%]
tests/comparators/test_binary.py::test_with_compare_details_and_fallback PASSED [  4%]
tests/comparators/test_binary.py::test_with_compare_details_and_no_actual_differences PASSED [  5%]
tests/comparators/test_binary.py::test_with_compare_details_and_failed_process PASSED [  5%]
tests/comparators/test_binary.py::test_with_compare_details_and_parsing_error PASSED [  5%]
tests/comparators/test_binary.py::test_with_compare_details_and_extraction_error PASSED [  5%]
tests/comparators/test_binary.py::test_with_compare_details_and_tool_not_found SKIPPED [  5%]
tests/comparators/test_binary.py::test_compare_two_nonexisting_files PASSED [  5%]
tests/comparators/test_binary.py::test_symlink_to_dir PASSED             [  5%]
tests/comparators/test_binwalk.py::test_identification SKIPPED (requires
binwalk Python module)                                                   [  6%]
tests/comparators/test_binwalk.py::test_no_differences SKIPPED (requires
binwalk Python module)                                                   [  6%]
tests/comparators/test_binwalk.py::test_listing SKIPPED (requires
binwalk Python module)                                                   [  6%]
tests/comparators/test_binwalk.py::test_symlink SKIPPED (requires
binwalk Python module)                                                   [  6%]
tests/comparators/test_binwalk.py::test_compare_non_existing SKIPPED     [  6%]
tests/comparators/test_bzip2.py::test_identification PASSED              [  6%]
tests/comparators/test_bzip2.py::test_no_differences PASSED              [  6%]
tests/comparators/test_bzip2.py::test_content_source PASSED              [  6%]
tests/comparators/test_bzip2.py::test_content_source_without_extension PASSED [  7%]
tests/comparators/test_bzip2.py::test_content_diff PASSED                [  7%]
tests/comparators/test_bzip2.py::test_compare_non_existing PASSED        [  7%]
tests/comparators/test_cbfs.py::test_identification_using_offset PASSED  [  7%]
tests/comparators/test_cbfs.py::test_identification_without_offset PASSED [  7%]
tests/comparators/test_cbfs.py::test_no_differences PASSED               [  7%]
tests/comparators/test_cbfs.py::test_listing PASSED                      [  7%]
tests/comparators/test_cbfs.py::test_content PASSED                      [  7%]
tests/comparators/test_cbfs.py::test_compare_non_existing PASSED         [  8%]
tests/comparators/test_containers.py::test_equal PASSED                  [  8%]
tests/comparators/test_containers.py::test_different PASSED              [  8%]
tests/comparators/test_cpio.py::test_identification PASSED               [  8%]
tests/comparators/test_cpio.py::test_no_differences PASSED               [  8%]
tests/comparators/test_cpio.py::test_listing PASSED                      [  8%]
tests/comparators/test_cpio.py::test_symlink PASSED                      [  8%]
tests/comparators/test_cpio.py::test_compressed_files PASSED             [  8%]
tests/comparators/test_cpio.py::test_compare_non_existing PASSED         [  9%]
tests/comparators/test_deb.py::test_identification PASSED                [  9%]
tests/comparators/test_deb.py::test_no_differences PASSED                [  9%]
tests/comparators/test_deb.py::test_metadata PASSED                      [  9%]
tests/comparators/test_deb.py::test_compressed_files PASSED              [  9%]
tests/comparators/test_deb.py::test_identification_of_md5sums_outside_deb PASSED [  9%]
tests/comparators/test_deb.py::test_identification_of_md5sums_in_deb PASSED [  9%]
tests/comparators/test_deb.py::test_md5sums PASSED                       [  9%]
tests/comparators/test_deb.py::test_identical_files_in_md5sums PASSED    [ 10%]
tests/comparators/test_deb.py::test_identification_of_data_tar PASSED    [ 10%]
tests/comparators/test_deb.py::test_skip_comparison_of_known_identical_files PASSED [ 10%]
tests/comparators/test_deb.py::test_compare_non_existing PASSED          [ 10%]
tests/comparators/test_deb.py::test_compare_different_compression PASSED [ 10%]
tests/comparators/test_deb.py::test_uncompressed_data_tar PASSED         [ 10%]
tests/comparators/test_deb.py::test_uncompressed_control_tar PASSED      [ 10%]
tests/comparators/test_deb.py::test_compare_different_compression_multiple_files PASSED [ 10%]
tests/comparators/test_debian.py::test_dot_changes_identification PASSED [ 11%]
tests/comparators/test_debian.py::test_dot_changes_invalid PASSED        [ 11%]
tests/comparators/test_debian.py::test_dot_changes_no_differences PASSED [ 11%]
tests/comparators/test_debian.py::test_dot_changes_no_differences_exclude_buildinfo PASSED [ 11%]
tests/comparators/test_debian.py::test_dot_changes_identical_contents_and_different_files PASSED [ 11%]
tests/comparators/test_debian.py::test_dot_changes_different_contents_and_identical_files PASSED [ 11%]
tests/comparators/test_debian.py::test_dot_dsc_identification PASSED     [ 11%]
tests/comparators/test_debian.py::test_dot_dsc_no_associated_tar_gz PASSED [ 12%]
tests/comparators/test_debian.py::test_dot_dsc_no_differences PASSED     [ 12%]
tests/comparators/test_debian.py::test_dot_dsc_internal_diff PASSED      [ 12%]
tests/comparators/test_debian.py::test_dot_dsc_compare_non_existing PASSED [ 12%]
tests/comparators/test_debian.py::test_dot_buildinfo_identification PASSED [ 12%]
tests/comparators/test_debian.py::test_dot_buildinfo_no_deb PASSED       [ 12%]
tests/comparators/test_debian.py::test_dot_buildinfo_no_differences PASSED [ 12%]
tests/comparators/test_debian.py::test_dot_buildinfo_internal_diff PASSED [ 12%]
tests/comparators/test_debian.py::test_dot_buildinfo_compare_non_existing PASSED [ 13%]
tests/comparators/test_debian.py::test_fallback_comparisons PASSED       [ 13%]
tests/comparators/test_debian.py::test_unicode_identification PASSED     [ 13%]
tests/comparators/test_device.py::test_identification PASSED             [ 13%]
tests/comparators/test_device.py::test_diff PASSED                       [ 13%]
tests/comparators/test_device.py::test_diff_reverse PASSED               [ 13%]
tests/comparators/test_dex.py::test_identification PASSED                [ 13%]
tests/comparators/test_dex.py::test_no_differences PASSED                [ 13%]
tests/comparators/test_dex.py::test_differences SKIPPED (requires javap
min 9.0.4 >= 14.0; 1.8.0_502 detected)                                   [ 14%]
tests/comparators/test_dex.py::test_javap_14_differences SKIPPED         [ 14%]
tests/comparators/test_dex.py::test_compare_non_existing XPASS           [ 14%]
tests/comparators/test_directory.py::test_no_differences PASSED          [ 14%]
tests/comparators/test_directory.py::test_no_differences_with_extra_slash PASSED [ 14%]
tests/comparators/test_directory.py::test_content PASSED                 [ 14%]
tests/comparators/test_directory.py::test_stat PASSED                    [ 14%]
tests/comparators/test_directory.py::test_compare_to_file PASSED         [ 14%]
tests/comparators/test_directory.py::test_compare_to_device PASSED       [ 15%]
tests/comparators/test_directory.py::test_compare_to_symlink PASSED      [ 15%]
tests/comparators/test_directory.py::test_compare_to_dangling_symlink PASSED [ 15%]
tests/comparators/test_directory.py::test_compare_both_ways PASSED       [ 15%]
tests/comparators/test_directory.py::test_identical_files_different_mtime PASSED [ 15%]
tests/comparators/test_docx.py::test_identification PASSED               [ 15%]
tests/comparators/test_docx.py::test_no_differences PASSED               [ 15%]
tests/comparators/test_docx.py::test_diff SKIPPED (requires docx2txt)    [ 15%]
tests/comparators/test_docx.py::test_compare_non_existing SKIPPED        [ 16%]
tests/comparators/test_dtb.py::test_identification PASSED                [ 16%]
tests/comparators/test_dtb.py::test_no_differences PASSED                [ 16%]
tests/comparators/test_dtb.py::test_diff PASSED                          [ 16%]
tests/comparators/test_dtb.py::test_compare_non_existing PASSED          [ 16%]
tests/comparators/test_elf.py::test_obj_identification PASSED            [ 16%]
tests/comparators/test_elf.py::test_obj_no_differences PASSED            [ 16%]
tests/comparators/test_elf.py::test_obj_compare_non_existing PASSED      [ 16%]
tests/comparators/test_elf.py::test_diff PASSED                          [ 17%]
tests/comparators/test_elf.py::test_lib_identification PASSED            [ 17%]
tests/comparators/test_elf.py::test_lib_no_differences PASSED            [ 17%]
tests/comparators/test_elf.py::test_lib_differences PASSED               [ 17%]
tests/comparators/test_elf.py::test_lib_compare_non_existing PASSED      [ 17%]
tests/comparators/test_elf.py::test_libmix_differences PASSED            [ 17%]
tests/comparators/test_elf.py::test_differences_with_dbgsym PASSED       [ 17%]
tests/comparators/test_elf.py::test_original_gnu_debuglink PASSED        [ 18%]
tests/comparators/test_elf.py::test_ignore_readelf_errors1_identify PASSED [ 18%]
tests/comparators/test_elf.py::test_ignore_readelf_errors2_identify PASSED [ 18%]
tests/comparators/test_elf.py::test_ignore_readelf_errors PASSED         [ 18%]
tests/comparators/test_elf_decompiler.py::test_obj_compare_non_existing SKIPPED [ 18%]
tests/comparators/test_elf_decompiler.py::test_ghidra_diff SKIPPED       [ 18%]
tests/comparators/test_elf_decompiler.py::test_radare2_diff SKIPPED      [ 18%]
tests/comparators/test_epub.py::test_identification PASSED               [ 18%]
tests/comparators/test_epub.py::test_no_differences PASSED               [ 19%]
tests/comparators/test_epub.py::test_differences PASSED                  [ 19%]
tests/comparators/test_epub.py::test_compare_non_existing PASSED         [ 19%]
tests/comparators/test_ffprobe.py::test_identification PASSED            [ 19%]
tests/comparators/test_ffprobe.py::test_no_differences PASSED            [ 19%]
tests/comparators/test_ffprobe.py::test_diff PASSED                      [ 19%]
tests/comparators/test_ffprobe.py::test_compare_non_existing PASSED      [ 19%]
tests/comparators/test_fit.py::test_identification PASSED                [ 19%]
tests/comparators/test_fit.py::test_no_differences PASSED                [ 20%]
tests/comparators/test_fit.py::test_file_differences PASSED              [ 20%]
tests/comparators/test_fit.py::test_nested_listing PASSED                [ 20%]
tests/comparators/test_fit.py::test_nested_symlink PASSED                [ 20%]
tests/comparators/test_fit.py::test_nested_compressed_files PASSED       [ 20%]
tests/comparators/test_fit.py::test_compare_non_existing PASSED          [ 20%]
tests/comparators/test_fontconfig.py::test_identification PASSED         [ 20%]
tests/comparators/test_fontconfig.py::test_no_differences PASSED         [ 20%]
tests/comparators/test_fontconfig.py::test_diff PASSED                   [ 21%]
tests/comparators/test_fonts.py::test_identification PASSED              [ 21%]
tests/comparators/test_fonts.py::test_no_differences PASSED              [ 21%]
tests/comparators/test_fonts.py::test_diff PASSED                        [ 21%]
tests/comparators/test_fonts.py::test_compare_non_existing PASSED        [ 21%]
tests/comparators/test_fsimage.py::test_identification PASSED            [ 21%]
tests/comparators/test_fsimage.py::test_identification_fat12 PASSED      [ 21%]
tests/comparators/test_fsimage.py::test_identification_fat16 PASSED      [ 21%]
tests/comparators/test_fsimage.py::test_identification_fat32 PASSED      [ 22%]
tests/comparators/test_fsimage.py::test_no_differences SKIPPED (guestfs
not working on the system: RuntimeError('cannot find any suitable
libguestfs supermin, fixed or old-style appliance on LIBGUESTFS_PATH
(search path: /nix/store/mljxvi1a5k05avaza52jkbxa4p8yj7xx-
libguestfs-1.56.2/lib/guestfs)'))                                        [ 22%]
tests/comparators/test_fsimage.py::test_differences SKIPPED (guestfs not
working on the system: RuntimeError('cannot find any suitable libguestfs
supermin, fixed or old-style appliance on LIBGUESTFS_PATH (search path:
/nix/store/mljxvi1a5k05avaza52jkbxa4p8yj7xx-
libguestfs-1.56.2/lib/guestfs)'))                                        [ 22%]
tests/comparators/test_fsimage.py::test_compare_non_existing SKIPPEDitable libguestfs supermin, fixed or old-style appliance on
LIBGUESTFS_PATH (search path:
/nix/store/mljxvi1a5k05avaza52jkbxa4p8yj7xx-
libguestfs-1.56.2/lib/guestfs)'))                                        [ 22%]
tests/comparators/test_fsimage.py::test_differences_fat SKIPPED (guestfs
not working on the system: RuntimeError('cannot find any suitable
libguestfs supermin, fixed or old-style appliance on LIBGUESTFS_PATH
(search path: /nix/store/mljxvi1a5k05avaza52jkbxa4p8yj7xx-
libguestfs-1.56.2/lib/guestfs)'))                                        [ 22%]
tests/comparators/test_gettext.py::test_identification PASSED            [ 22%]
tests/comparators/test_gettext.py::test_no_differences PASSED            [ 22%]
tests/comparators/test_gettext.py::test_diff PASSED                      [ 22%]
tests/comparators/test_gettext.py::test_charsets PASSED                  [ 23%]
tests/comparators/test_gettext.py::test_compare_non_existing PASSED      [ 23%]
tests/comparators/test_gif.py::test_identification PASSED                [ 23%]
tests/comparators/test_gif.py::test_no_differences PASSED                [ 23%]
tests/comparators/test_gif.py::test_diff PASSED                          [ 23%]
tests/comparators/test_gif.py::test_compare_non_existing PASSED          [ 23%]
tests/comparators/test_gif.py::test_has_visuals PASSED                   [ 23%]
tests/comparators/test_gif.py::test_no_visuals_different_size PASSED     [ 24%]
tests/comparators/test_git.py::test_identification PASSED                [ 24%]
tests/comparators/test_git.py::test_no_differences PASSED                [ 24%]
tests/comparators/test_git.py::test_diff PASSED                          [ 24%]
tests/comparators/test_gnumeric.py::test_identification PASSED           [ 24%]
tests/comparators/test_gnumeric.py::test_no_differences PASSED           [ 24%]
tests/comparators/test_gnumeric.py::test_diff PASSED                     [ 24%]
tests/comparators/test_gnumeric.py::test_compare_non_existing PASSED     [ 24%]
tests/comparators/test_gzip.py::test_identification PASSED               [ 25%]
tests/comparators/test_gzip.py::test_fallback_recognizes PASSED          [ 25%]
tests/comparators/test_gzip.py::test_no_differences PASSED               [ 25%]
tests/comparators/test_gzip.py::test_metadata PASSED                     [ 25%]
tests/comparators/test_gzip.py::test_content_source PASSED               [ 25%]
tests/comparators/test_gzip.py::test_content_source_without_extension PASSED [ 25%]
tests/comparators/test_gzip.py::test_content_diff PASSED                 [ 25%]
tests/comparators/test_gzip.py::test_compare_non_existing PASSED         [ 25%]
tests/comparators/test_haskell.py::test_identification SKIPPED (mismatch
between system ghc and fixture)                                          [ 26%]
tests/comparators/test_haskell.py::test_no_differences PASSED            [ 26%]
tests/comparators/test_haskell.py::test_diff SKIPPED (mismatch between
system ghc and fixture)                                                  [ 26%]
tests/comparators/test_hdf.py::test_identification PASSED                [ 26%]
tests/comparators/test_hdf.py::test_no_differences PASSED                [ 26%]
tests/comparators/test_hdf.py::test_diff PASSED                          [ 26%]
tests/comparators/test_hdf.py::test_compare_non_existing PASSED          [ 26%]
tests/comparators/test_html.py::test_identification PASSED               [ 26%]
tests/comparators/test_html.py::test_no_differences PASSED               [ 27%]
tests/comparators/test_html.py::test_diff PASSED                         [ 27%]
tests/comparators/test_icc.py::test_identification PASSED                [ 27%]
tests/comparators/test_icc.py::test_no_differences PASSED                [ 27%]
tests/comparators/test_icc.py::test_diff PASSED                          [ 27%]
tests/comparators/test_icc.py::test_compare_non_existing PASSED          [ 27%]
tests/comparators/test_ico_image.py::test_identification PASSED          [ 27%]
tests/comparators/test_ico_image.py::test_no_differences PASSED          [ 27%]
tests/comparators/test_ico_image.py::test_diff PASSED                    [ 28%]
tests/comparators/test_ico_image.py::test_has_visuals PASSED             [ 28%]
tests/comparators/test_ipk.py::test_identification PASSED                [ 28%]
tests/comparators/test_ipk.py::test_no_differences PASSED                [ 28%]
tests/comparators/test_ipk.py::test_metadata PASSED                      [ 28%]
tests/comparators/test_ipk.py::test_compressed_files PASSED              [ 28%]
tests/comparators/test_ipk.py::test_compare_non_existing PASSED          [ 28%]
tests/comparators/test_iso9660.py::test_identification PASSED            [ 28%]
tests/comparators/test_iso9660.py::test_no_differences PASSED            [ 29%]
tests/comparators/test_iso9660.py::test_iso9660_content PASSED           [ 29%]
tests/comparators/test_iso9660.py::test_iso9660_rockridge PASSED         [ 29%]
tests/comparators/test_iso9660.py::test_symlink PASSED                   [ 29%]
tests/comparators/test_iso9660.py::test_compressed_files PASSED          [ 29%]
tests/comparators/test_iso9660.py::test_compare_non_existing PASSED      [ 29%]
tests/comparators/test_java.py::test_identification PASSED               [ 29%]
tests/comparators/test_java.py::test_no_differences PASSED               [ 30%]
tests/comparators/test_java.py::test_diff_procyon PASSED                 [ 30%]
tests/comparators/test_java.py::test_diff_javap SKIPPED (requires javap
min 9.0.4 >= 14.0; 1.8.0_502 detected)                                   [ 30%]
tests/comparators/test_java.py::test_diff_javap_14 SKIPPED (requires
javap >= 14.0; 1.8.0_502 detected)                                       [ 30%]
tests/comparators/test_java.py::test_compare_non_existing_procyon PASSED [ 30%]
tests/comparators/test_java.py::test_compare_non_existing_javap PASSED   [ 30%]
tests/comparators/test_javascript.py::test_identification PASSED         [ 30%]
tests/comparators/test_javascript.py::test_no_differences PASSED         [ 30%]
tests/comparators/test_javascript.py::test_diff PASSED                   [ 31%]
tests/comparators/test_javascript.py::test_compare_non_existing PASSED   [ 31%]
tests/comparators/test_jpeg_image.py::test_identification PASSED         [ 31%]
tests/comparators/test_jpeg_image.py::test_no_differences PASSED         [ 31%]
tests/comparators/test_jpeg_image.py::test_diff PASSED                   [ 31%]
tests/comparators/test_jpeg_image.py::test_compare_non_existing PASSED   [ 31%]
tests/comparators/test_jpeg_image.py::test_has_visuals SKIPPED (requires
convert min 6.9.6 >= 7.0.0; 7.1.2-24 detected)                           [ 31%]
tests/comparators/test_json.py::test_identification PASSED               [ 31%]
tests/comparators/test_json.py::test_invalid PASSED                      [ 32%]
tests/comparators/test_json.py::test_no_differences PASSED               [ 32%]
tests/comparators/test_json.py::test_diff PASSED                         [ 32%]
tests/comparators/test_json.py::test_compare_non_existing PASSED         [ 32%]
tests/comparators/test_json.py::test_ordering_differences PASSED         [ 32%]
tests/comparators/test_kbx.py::test_identification PASSED                [ 32%]
tests/comparators/test_kbx.py::test_no_differences PASSED                [ 32%]
tests/comparators/test_kbx.py::test_diff PASSED                          [ 32%]
tests/comparators/test_kbx.py::test_compare_non_existing PASSED          [ 33%]
tests/comparators/test_lz4.py::test_identification PASSED                [ 33%]
tests/comparators/test_lz4.py::test_no_differences PASSED                [ 33%]
tests/comparators/test_lz4.py::test_content_source PASSED                [ 33%]
tests/comparators/test_lz4.py::test_content_source_without_extension PASSED [ 33%]
tests/comparators/test_lz4.py::test_content_diff PASSED                  [ 33%]
tests/comparators/test_lz4.py::test_compare_non_existing PASSED          [ 33%]
tests/comparators/test_lzip.py::test_identification PASSED               [ 33%]
tests/comparators/test_lzip.py::test_no_differences PASSED               [ 34%]
tests/comparators/test_lzip.py::test_content_source PASSED               [ 34%]
tests/comparators/test_lzip.py::test_content_source_without_extension PASSED [ 34%]
tests/comparators/test_lzip.py::test_content_diff PASSED                 [ 34%]
tests/comparators/test_lzip.py::test_compare_non_existing PASSED         [ 34%]
tests/comparators/test_lzma.py::test_identification PASSED               [ 34%]
tests/comparators/test_lzma.py::test_no_differences PASSED               [ 34%]
tests/comparators/test_lzma.py::test_content_source PASSED               [ 34%]
tests/comparators/test_lzma.py::test_content_source_without_extension PASSED [ 35%]
tests/comparators/test_lzma.py::test_content_diff PASSED                 [ 35%]
tests/comparators/test_lzma.py::test_compare_non_existing PASSED         [ 35%]
tests/comparators/test_macho.py::test_obj_identification PASSED          [ 35%]
tests/comparators/test_macho.py::test_obj_no_differences PASSED          [ 35%]
tests/comparators/test_macho.py::test_otool_obj_compare_non_existing SKIPPED [ 35%]
tests/comparators/test_macho.py::test_otool_diff SKIPPED (requires otool
and lipo)                                                                [ 35%]
tests/comparators/test_macho.py::test_llvm_obj_compare_non_existing PASSED [ 36%]
tests/comparators/test_macho.py::test_llvm_diff PASSED                   [ 36%]
tests/comparators/test_macho_decompiler.py::test_obj_compare_non_existing SKIPPED [ 36%]
tests/comparators/test_macho_decompiler.py::test_ghidra_diff SKIPPED     [ 36%]
tests/comparators/test_macho_decompiler.py::test_radare2_diff SKIPPED    [ 36%]
tests/comparators/test_mono.py::test_identification PASSED               [ 36%]
tests/comparators/test_mono.py::test_no_differences PASSED               [ 36%]
tests/comparators/test_mono.py::test_diff PASSED                         [ 36%]
tests/comparators/test_mono.py::test_compare_non_existing PASSED         [ 37%]
tests/comparators/test_ocaml.py::test_identification PASSED              [ 37%]
tests/comparators/test_ocaml.py::test_no_differences PASSED              [ 37%]
tests/comparators/test_ocaml.py::test_diff PASSED                        [ 37%]
tests/comparators/test_ocaml.py::test_compare_non_existing PASSED        [ 37%]
tests/comparators/test_odt.py::test_identification PASSED                [ 37%]
tests/comparators/test_odt.py::test_no_differences PASSED                [ 37%]
tests/comparators/test_odt.py::test_diff PASSED                          [ 37%]
tests/comparators/test_odt.py::test_compare_non_existing PASSED          [ 38%]
tests/comparators/test_ogg.py::test_identification PASSED                [ 38%]
tests/comparators/test_ogg.py::test_no_differences PASSED                [ 38%]
tests/comparators/test_ogg.py::test_diff PASSED                          [ 38%]
tests/comparators/test_ogg.py::test_compare_non_existing PASSED          [ 38%]
tests/comparators/test_openssh_pub_key.py::test_identification_dsa PASSED [ 38%]
tests/comparators/test_openssh_pub_key.py::test_identification_rsa PASSED [ 38%]
tests/comparators/test_openssh_pub_key.py::test_identification_ed25519 PASSED [ 38%]
tests/comparators/test_openssh_pub_key.py::test_no_differences PASSED    [ 39%]
tests/comparators/test_openssh_pub_key.py::test_diff12 SKIPPED (requires
ssh-keygen <= 9.7p1; 10.3p1 detected)                                    [ 39%]
tests/comparators/test_openssh_pub_key.py::test_diff23 PASSED            [ 39%]
tests/comparators/test_openssh_pub_key.py::test_compare_non_existing PASSED [ 39%]
tests/comparators/test_openssl.py::test_identification PASSED            [ 39%]
tests/comparators/test_openssl.py::test_no_differences PASSED            [ 39%]
tests/comparators/test_openssl.py::test_differences PASSED               [ 39%]
tests/comparators/test_pcap.py::test_identification PASSED               [ 39%]
tests/comparators/test_pcap.py::test_no_differences PASSED               [ 40%]
tests/comparators/test_pcap.py::test_diff PASSED                         [ 40%]
tests/comparators/test_pcap.py::test_compare_non_existing PASSED         [ 40%]
tests/comparators/test_pdf.py::test_identification PASSED                [ 40%]
tests/comparators/test_pdf.py::test_no_differences PASSED                [ 40%]
tests/comparators/test_pdf.py::test_differences_found_with_weird_encoding PASSED [ 40%]
tests/comparators/test_pdf.py::test_text_diff PASSED                     [ 40%]
tests/comparators/test_pdf.py::test_compare_non_existing PASSED          [ 40%]
tests/comparators/test_pdf.py::test_metadata PASSED                      [ 41%]
tests/comparators/test_pdf.py::test_annotations PASSED                   [ 41%]
tests/comparators/test_pgp.py::test_identification PASSED                [ 41%]
tests/comparators/test_pgp.py::test_no_differences PASSED                [ 41%]
tests/comparators/test_pgp.py::test_diff PASSED                          [ 41%]
tests/comparators/test_pgp.py::test_compare_non_existing PASSED          [ 41%]
tests/comparators/test_pgp.py::test_pgp_signature_identification PASSED  [ 41%]
tests/comparators/test_pgp.py::test_pgp_signature PASSED                 [ 42%]
tests/comparators/test_pgp.py::test_signed_identification PASSED         [ 42%]
tests/comparators/test_pgp.py::test_signed_diff PASSED                   [ 42%]
tests/comparators/test_png.py::test_identification PASSED                [ 42%]
tests/comparators/test_png.py::test_no_differences PASSED                [ 42%]
tests/comparators/test_png.py::test_diff PASSED                          [ 42%]
tests/comparators/test_png.py::test_compare_non_existing PASSED          [ 42%]
tests/comparators/test_png.py::test_has_visuals PASSED                   [ 42%]
tests/comparators/test_ppu.py::test_identification PASSED                [ 43%]
tests/comparators/test_ppu.py::test_no_differences PASSED                [ 43%]
tests/comparators/test_ppu.py::test_diff PASSED                          [ 43%]
tests/comparators/test_ppu.py::test_compare_non_existing PASSED          [ 43%]
tests/comparators/test_ps.py::test_identification PASSED                 [ 43%]
tests/comparators/test_ps.py::test_no_differences PASSED                 [ 43%]
tests/comparators/test_ps.py::test_internal_diff PASSED                  [ 43%]
tests/comparators/test_ps.py::test_text_diff PASSED                      [ 43%]
tests/comparators/test_ps.py::test_compare_non_existing PASSED           [ 44%]
tests/comparators/test_python.py::test_identification PASSED             [ 44%]
tests/comparators/test_python.py::test_no_differences PASSED             [ 44%]
tests/comparators/test_python.py::test_diff PASSED                       [ 44%]
tests/comparators/test_python.py::test_compare_non_existing PASSED       [ 44%]
tests/comparators/test_rdata.py::test_identification PASSED              [ 44%]
tests/comparators/test_rdata.py::test_no_differences PASSED              [ 44%]
tests/comparators/test_rdata.py::test_num_items_rdb PASSED               [ 44%]
tests/comparators/test_rdata.py::test_item_rdb PASSED                    [ 45%]
tests/comparators/test_rdata.py::test_num_items_rdx PASSED               [ 45%]
tests/comparators/test_rdata.py::test_item_rdx PASSED                    [ 45%]
tests/comparators/test_rlib.py::test_identification PASSED               [ 45%]
tests/comparators/test_rlib.py::test_no_differences PASSED               [ 45%]
tests/comparators/test_rlib.py::test_num_items PASSED                    [ 45%]
tests/comparators/test_rlib.py::test_item0_armap PASSED                  [ 45%]
tests/comparators/test_rlib.py::test_item1_elf PASSED                    [ 45%]
tests/comparators/test_rlib.py::test_item2_rust_metadata_bin PASSED      [ 46%]
tests/comparators/test_rlib.py::test_compare_non_existing PASSED         [ 46%]
tests/comparators/test_rpm.py::test_identification PASSED                [ 46%]
tests/comparators/test_rpm.py::test_no_differences PASSED                [ 46%]
tests/comparators/test_rpm.py::test_header PASSED                        [ 46%]
tests/comparators/test_rpm.py::test_listing PASSED                       [ 46%]
tests/comparators/test_rpm.py::test_content PASSED                       [ 46%]
tests/comparators/test_rpm.py::test_compare_non_existing PASSED          [ 46%]
tests/comparators/test_rpm.py::test_fallback_comparison PASSED           [ 47%]
tests/comparators/test_sevenz.py::test_identification PASSED             [ 47%]
tests/comparators/test_sevenz.py::test_no_differences PASSED             [ 47%]
tests/comparators/test_sevenz.py::test_content_source SKIPPED (requires
7z)                                                                      [ 47%]
tests/comparators/test_sevenz.py::test_content_source_without_extension SKIPPED [ 47%]
tests/comparators/test_sevenz.py::test_metadata_diff SKIPPED (requires
7z)                                                                      [ 47%]
tests/comparators/test_sevenz.py::test_compare_non_existing SKIPPED      [ 47%]
tests/comparators/test_sockets.py::test_sockets PASSED                   [ 48%]
tests/comparators/test_sphinx.py::test_identification PASSED             [ 48%]
tests/comparators/test_sphinx.py::test_no_differences PASSED             [ 48%]
tests/comparators/test_sphinx.py::test_diff PASSED                       [ 48%]
tests/comparators/test_sqlite.py::test_identification PASSED             [ 48%]
tests/comparators/test_sqlite.py::test_no_differences PASSED             [ 48%]
tests/comparators/test_sqlite.py::test_diff PASSED                       [ 48%]
tests/comparators/test_sqlite.py::test_compare_non_existing PASSED       [ 48%]
tests/comparators/test_squashfs.py::test_identification PASSED           [ 49%]
tests/comparators/test_squashfs.py::test_no_differences PASSED           [ 49%]
tests/comparators/test_squashfs.py::test_no_warnings PASSED              [ 49%]
tests/comparators/test_squashfs.py::test_superblock PASSED               [ 49%]
tests/comparators/test_squashfs.py::test_symlink PASSED                  [ 49%]
tests/comparators/test_squashfs.py::test_compressed_files PASSED         [ 49%]
tests/comparators/test_squashfs.py::test_compare_non_existing PASSED     [ 49%]
tests/comparators/test_squashfs.py::test_symlink_root PASSED             [ 49%]
tests/comparators/test_symlink.py::test_destination PASSED               [ 50%]
tests/comparators/test_tar.py::test_identification PASSED                [ 50%]
tests/comparators/test_tar.py::test_no_differences PASSED                [ 50%]
tests/comparators/test_tar.py::test_listing PASSED                       [ 50%]
tests/comparators/test_tar.py::test_symlinks PASSED                      [ 50%]
tests/comparators/test_tar.py::test_text_file PASSED                     [ 50%]
tests/comparators/test_tar.py::test_compare_non_existing PASSED          [ 50%]
tests/comparators/test_tar.py::test_no_permissions_dir_in_tarball PASSED [ 50%]
tests/comparators/test_text.py::test_no_differences PASSED               [ 51%]
tests/comparators/test_text.py::test_difference_in_ascii PASSED          [ 51%]
tests/comparators/test_text.py::test_difference_in_unicode PASSED        [ 51%]
tests/comparators/test_text.py::test_difference_between_iso88591_and_unicode PASSED [ 51%]
tests/comparators/test_text.py::test_difference_between_iso88591_and_unicode_only PASSED [ 51%]
tests/comparators/test_text.py::test_compare_non_existing PASSED         [ 51%]
tests/comparators/test_text.py::test_ordering_differences PASSED         [ 51%]
tests/comparators/test_text.py::test_ending_differences PASSED           [ 51%]
tests/comparators/test_text.py::test_text_fallback PASSED                [ 52%]
tests/comparators/test_uimage.py::test_identification PASSED             [ 52%]
tests/comparators/test_uimage.py::test_no_differences PASSED             [ 52%]
tests/comparators/test_uimage.py::test_file_differences PASSED           [ 52%]
tests/comparators/test_uimage.py::test_nested_listing PASSED             [ 52%]
tests/comparators/test_uimage.py::test_nested_symlink PASSED             [ 52%]
tests/comparators/test_uimage.py::test_nested_compressed_files PASSED    [ 52%]
tests/comparators/test_uimage.py::test_compare_non_existing PASSED       [ 53%]
tests/comparators/test_uki.py::test_no_differences PASSED                [ 53%]
tests/comparators/test_uki.py::test_diff PASSED                          [ 53%]
tests/comparators/test_utils.py::test_tools_missing PASSED               [ 53%]
tests/comparators/test_utils.py::test_skip_unless_tools_exist_empty SKIPPED [ 53%]
tests/comparators/test_utils.py::test_skip_unless_tools_exist_missing SKIPPED [ 53%]
tests/comparators/test_utils.py::test_fuzzy_matching PASSED              [ 53%]
tests/comparators/test_utils.py::test_fuzzy_matching_only_once PASSED    [ 53%]
tests/comparators/test_utils.py::test_no_fuzzy_matching PASSED           [ 54%]
tests/comparators/test_utils.py::test_no_fuzzy_matching_new_file PASSED  [ 54%]
tests/comparators/test_utils.py::test_trim_stderr_in_command PASSED      [ 54%]
tests/comparators/test_wasm.py::test_identification PASSED               [ 54%]
tests/comparators/test_wasm.py::test_no_differences PASSED               [ 54%]
tests/comparators/test_wasm.py::test_diff PASSED                         [ 54%]
tests/comparators/test_wasm.py::test_compare_non_existing PASSED         [ 54%]
tests/comparators/test_xml.py::test_identification PASSED                [ 54%]
tests/comparators/test_xml.py::test_invalid PASSED                       [ 55%]
tests/comparators/test_xml.py::test_no_differences PASSED                [ 55%]
tests/comparators/test_xml.py::test_diff PASSED                          [ 55%]
tests/comparators/test_xml.py::test_ordering_differences PASSED          [ 55%]
tests/comparators/test_xsb.py::test_identification PASSED                [ 55%]
tests/comparators/test_xsb.py::test_no_differences PASSED                [ 55%]
tests/comparators/test_xsb.py::test_diff PASSED                          [ 55%]
tests/comparators/test_xsb.py::test_compare_non_existing PASSED          [ 55%]
tests/comparators/test_xz.py::test_identification PASSED                 [ 56%]
tests/comparators/test_xz.py::test_no_differences PASSED                 [ 56%]
tests/comparators/test_xz.py::test_content_source PASSED                 [ 56%]
tests/comparators/test_xz.py::test_content_source_without_extension PASSED [ 56%]
tests/comparators/test_xz.py::test_content_diff PASSED                   [ 56%]
tests/comparators/test_xz.py::test_compare_non_existing PASSED           [ 56%]
tests/comparators/test_xz.py::test_content_source_verbose PASSED         [ 56%]
tests/comparators/test_zip.py::test_identification PASSED                [ 56%]
tests/comparators/test_zip.py::test_no_differences PASSED                [ 57%]
tests/comparators/test_zip.py::test_metadata FAILED                      [ 57%]
tests/comparators/test_zip.py::test_compressed_files PASSED              [ 57%]
tests/comparators/test_zip.py::test_extra_fields FAILED                  [ 57%]
tests/comparators/test_zip.py::test_compare_non_existing PASSED          [ 57%]
tests/comparators/test_zip.py::test_mozzip_identification PASSED         [ 57%]
tests/comparators/test_zip.py::test_mozzip_no_differences PASSED         [ 57%]
tests/comparators/test_zip.py::test_mozzip_metadata PASSED               [ 57%]
tests/comparators/test_zip.py::test_mozzip_compressed_files PASSED       [ 58%]
tests/comparators/test_zip.py::test_mozzip_compare_non_existing PASSED   [ 58%]
tests/comparators/test_zip.py::test_nupkg_identification PASSED          [ 58%]
tests/comparators/test_zip.py::test_nupkg_no_differences PASSED          [ 58%]
tests/comparators/test_zip.py::test_nupkg_metadata PASSED                [ 58%]
tests/comparators/test_zip.py::test_nupkg_compressed_files PASSED        [ 58%]
tests/comparators/test_zip.py::test_nupkg_compare_non_existing PASSED    [ 58%]
tests/comparators/test_zip.py::test_jmod_identification PASSED           [ 59%]
tests/comparators/test_zip.py::test_jmod_no_differences PASSED           [ 59%]
tests/comparators/test_zip.py::test_jmod_metadata PASSED                 [ 59%]
tests/comparators/test_zip.py::test_encrypted PASSED                     [ 59%]
tests/comparators/test_zip.py::test_commented PASSED                     [ 59%]
tests/comparators/test_zst.py::test_identification PASSED                [ 59%]
tests/comparators/test_zst.py::test_no_differences PASSED                [ 59%]
tests/comparators/test_zst.py::test_content_source PASSED                [ 59%]
tests/test_diff_mask.py::test_none PASSED                                [ 60%]
tests/test_diff_mask.py::test_all PASSED                                 [ 60%]
tests/test_diff_mask.py::test_specific PASSED                            [ 60%]
tests/test_difference.py::test_too_much_input_for_diff PASSED            [ 60%]
tests/test_difference.py::test_too_long_diff_block_lines PASSED          [ 60%]
tests/test_difference.py::test_size_updates PASSED                       [ 60%]
tests/test_difference.py::test_traverse_heapq PASSED                     [ 60%]
tests/test_difference.py::test_non_str_arguments_to_source1_source2 PASSED [ 60%]
tests/test_difference.py::test_adjust_diff_context PASSED                [ 61%]
tests/test_excludes.py::test_none PASSED                                 [ 61%]
tests/test_excludes.py::test_all PASSED                                  [ 61%]
tests/test_excludes.py::test_specific PASSED                             [ 61%]
tests/test_excludes.py::test_specific_case PASSED                        [ 61%]
tests/test_excludes.py::test_multiple PASSED                             [ 61%]
tests/test_excludes.py::test_nomatch PASSED                              [ 61%]
tests/test_excludes.py::test_wildcard PASSED                             [ 61%]
tests/test_main.py::test_non_existing_files PASSED                       [ 62%]
tests/test_main.py::test_non_existing_left_with_new_file PASSED          [ 62%]
tests/test_main.py::test_non_existing_right_with_new_file PASSED         [ 62%]
tests/test_main.py::test_non_existing_files_with_new_file PASSED         [ 62%]
tests/test_main.py::test_remove_temp_files_on_sigterm PASSED             [ 62%]
tests/test_main.py::test_ctrl_c_handling PASSED                          [ 62%]
tests/test_main.py::test_no_differences PASSED                           [ 62%]
tests/test_main.py::test_no_differences_directories PASSED               [ 62%]
tests/test_main.py::test_list_tools PASSED                               [ 63%]
tests/test_main.py::test_list_missing_tools PASSED                       [ 63%]
tests/test_main.py::test_profiling PASSED                                [ 63%]
tests/test_main.py::test_help PASSED                                     [ 63%]
tests/test_main.py::test_usage PASSED                                    [ 63%]
tests/test_main.py::test_valid_css PASSED                                [ 63%]
tests/test_main.py::test_invalid_css PASSED                              [ 63%]
tests/test_presenters.py::test_text_option_is_default PASSED             [ 63%]
tests/test_presenters.py::test_text_proper_indentation PASSED            [ 64%]
tests/test_presenters.py::test_text_option_color PASSED                  [ 64%]
tests/test_presenters.py::test_text_option_with_file PASSED              [ 64%]
tests/test_presenters.py::test_text_option_with_stdout PASSED            [ 64%]
tests/test_presenters.py::test_markdown PASSED                           [ 64%]
tests/test_presenters.py::test_restructuredtext PASSED                   [ 64%]
tests/test_presenters.py::test_json PASSED                               [ 64%]
tests/test_presenters.py::test_no_report_option PASSED                   [ 65%]
tests/test_presenters.py::test_html_option_with_file PASSED              [ 65%]
tests/test_presenters.py::test_html_visuals PASSED                       [ 65%]
tests/test_presenters.py::test_htmldir_option PASSED                     [ 65%]
tests/test_presenters.py::test_html_option_with_stdout PASSED            [ 65%]
tests/test_presenters.py::test_html_regression_875281 PASSED             [ 65%]
tests/test_presenters.py::test_html_presentation_issue_363 PASSED        [ 65%]
tests/test_presenters.py::test_html_presentation_issue_372 PASSED        [ 65%]
tests/test_presenters.py::test_limited_print PASSED                      [ 66%]
tests/test_presenters.py::test_partial_string PASSED                     [ 66%]
tests/test_presenters.py::test_partial_string_cont PASSED                [ 66%]
tests/test_presenters.py::test_partial_string_numl PASSED                [ 66%]
tests/test_presenters.py::test_partial_string_escape PASSED              [ 66%]
tests/test_progress.py::test_progress PASSED                             [ 66%]
tests/test_progress.py::test_status_fd PASSED                            [ 66%]
tests/test_quines.py::test_identification PASSED                         [ 66%]
tests/test_quines.py::test_no_differences PASSED                         [ 67%]
tests/test_quines.py::test_difference PASSED                             [ 67%]
tests/test_quines.py::test_identification_deb PASSED                     [ 67%]
tests/test_quines.py::test_differences_deb PASSED                        [ 67%]
tests/test_readers.py::test_json PASSED                                  [ 67%]
tests/test_source.py::test_code_is_black_clean SKIPPED (requires black
>= 26.1.0; ['25.1.0', '3.13.13'] detected)                               [ 67%]
tests/test_tools.py::test_all_tools_are_listed PASSED                    [ 67%]
tests/test_tools.py::test_get_tools PASSED                               [ 67%]
tests/test_tools.py::test_required_tool_not_found PASSED                 [ 68%]
tests/test_versions.py::test_version_comparisons[1.0-1.0-0] PASSED       [ 68%]
tests/test_versions.py::test_version_comparisons[1.0-2.0--1] PASSED      [ 68%]
tests/test_versions.py::test_version_comparisons[2.0-1.0-1] PASSED       [ 68%]
tests/test_versions.py::test_version_comparisons[2.0.1-2.0.1-0] PASSED   [ 68%]
tests/test_versions.py::test_version_comparisons[2.0-2.0.1--1] PASSED    [ 68%]
tests/test_versions.py::test_version_comparisons[2.0.1-2.0-1] PASSED     [ 68%]
tests/test_versions.py::test_version_comparisons[2.0.1a-2.0.1a-0] PASSED [ 68%]
tests/test_versions.py::test_version_comparisons[2.0.1a-2.0.1-1] PASSED  [ 69%]
tests/test_versions.py::test_version_comparisons[2.0.1-2.0.1a--1] PASSED [ 69%]
tests/test_versions.py::test_version_comparisons[5.5p1-5.5p1-0] PASSED   [ 69%]
tests/test_versions.py::test_version_comparisons[5.5p1-5.5p2--1] PASSED  [ 69%]
tests/test_versions.py::test_version_comparisons[5.5p2-5.5p1-1] PASSED   [ 69%]
tests/test_versions.py::test_version_comparisons[5.5p10-5.5p10-0] PASSED [ 69%]
tests/test_versions.py::test_version_comparisons[5.5p1-5.5p10--1] PASSED [ 69%]
tests/test_versions.py::test_version_comparisons[5.5p10-5.5p1-1] PASSED  [ 69%]
tests/test_versions.py::test_version_comparisons[10xyz-10.1xyz--1] PASSED [ 70%]
tests/test_versions.py::test_version_comparisons[10.1xyz-10xyz-1] PASSED [ 70%]
tests/test_versions.py::test_version_comparisons[xyz10-xyz10-0] PASSED   [ 70%]
tests/test_versions.py::test_version_comparisons[xyz10-xyz10.1--1] PASSED [ 70%]
tests/test_versions.py::test_version_comparisons[xyz10.1-xyz10-1] PASSED [ 70%]
tests/test_versions.py::test_version_comparisons[xyz.4-xyz.4-0] PASSED   [ 70%]
tests/test_versions.py::test_version_comparisons[xyz.4-8--1] PASSED      [ 70%]
tests/test_versions.py::test_version_comparisons[8-xyz.4-1] PASSED       [ 71%]
tests/test_versions.py::test_version_comparisons[xyz.4-2--1] PASSED      [ 71%]
tests/test_versions.py::test_version_comparisons[2-xyz.4-1] PASSED       [ 71%]
tests/test_versions.py::test_version_comparisons[5.5p2-5.6p1--1] PASSED  [ 71%]
tests/test_versions.py::test_version_comparisons[5.6p1-5.5p2-1] PASSED   [ 71%]
tests/test_versions.py::test_version_comparisons[5.6p1-6.5p1--1] PASSED  [ 71%]
tests/test_versions.py::test_version_comparisons[6.5p1-5.6p1-1] PASSED   [ 71%]
tests/test_versions.py::test_version_comparisons[6.0.rc1-6.0-1] PASSED   [ 71%]
tests/test_versions.py::test_version_comparisons[6.0-6.0.rc1--1] PASSED  [ 72%]
tests/test_versions.py::test_version_comparisons[10b2-10a1-1] PASSED     [ 72%]
tests/test_versions.py::test_version_comparisons[10a2-10b2--1] PASSED    [ 72%]
tests/test_versions.py::test_version_comparisons[1.0aa-1.0aa-0] PASSED   [ 72%]
tests/test_versions.py::test_version_comparisons[1.0a-1.0aa--1] PASSED   [ 72%]
tests/test_versions.py::test_version_comparisons[1.0aa-1.0a-1] PASSED    [ 72%]
tests/test_versions.py::test_version_comparisons[10.0001-10.0001-0] PASSED [ 72%]
tests/test_versions.py::test_version_comparisons[10.0001-10.1-0] PASSED  [ 72%]
tests/test_versions.py::test_version_comparisons[10.1-10.0001-0] PASSED  [ 73%]
tests/test_versions.py::test_version_comparisons[10.0001-10.0039--1] PASSED [ 73%]
tests/test_versions.py::test_version_comparisons[10.0039-10.0001-1] PASSED [ 73%]
tests/test_versions.py::test_version_comparisons[4.999.9-5.0--1] PASSED  [ 73%]
tests/test_versions.py::test_version_comparisons[5.0-4.999.9-1] PASSED   [ 73%]
tests/test_versions.py::test_version_comparisons[20101121-20101121-0] PASSED [ 73%]
tests/test_versions.py::test_version_comparisons[20101121-20101122--1] PASSED [ 73%]
tests/test_versions.py::test_version_comparisons[20101122-20101121-1] PASSED [ 73%]
tests/test_versions.py::test_version_comparisons[2_0-2_0-0] PASSED       [ 74%]
tests/test_versions.py::test_version_comparisons[2.0-2_0-0] PASSED       [ 74%]
tests/test_versions.py::test_version_comparisons[2_0-2.0-0] PASSED       [ 74%]
tests/test_versions.py::test_version_comparisons[2_0.-2_0-0] PASSED      [ 74%]
tests/test_versions.py::test_version_comparisons[2..0-2_0__-0] PASSED    [ 74%]
tests/test_versions.py::test_version_comparisons[2_0-__2.0-0] PASSED     [ 74%]
tests/test_versions.py::test_version_comparisons[2_1.-2_0-1] PASSED      [ 74%]
tests/test_versions.py::test_version_comparisons[2..1-2_0__-1] PASSED    [ 74%]
tests/test_versions.py::test_version_comparisons[2_1-__2.0-1] PASSED     [ 75%]
tests/test_versions.py::test_version_comparisons[2_1.-2_2--1] PASSED     [ 75%]
tests/test_versions.py::test_version_comparisons[2..1-2_2__--1] PASSED   [ 75%]
tests/test_versions.py::test_version_comparisons[2_1-__2.2--1] PASSED    [ 75%]
tests/test_versions.py::test_version_comparisons[a-a-0_0] PASSED         [ 75%]
tests/test_versions.py::test_version_comparisons[a+-a+-0] PASSED         [ 75%]
tests/test_versions.py::test_version_comparisons[a+-a_-0] PASSED         [ 75%]
tests/test_versions.py::test_version_comparisons[a_-a+-0] PASSED         [ 75%]
tests/test_versions.py::test_version_comparisons[+a-+a-0] PASSED         [ 76%]
tests/test_versions.py::test_version_comparisons[+a-_a-0] PASSED         [ 76%]
tests/test_versions.py::test_version_comparisons[_a-+a-0] PASSED         [ 76%]
tests/test_versions.py::test_version_comparisons[+_-+_-0] PASSED         [ 76%]
tests/test_versions.py::test_version_comparisons[_+-+_-0] PASSED         [ 76%]
tests/test_versions.py::test_version_comparisons[_+-_+-0] PASSED         [ 76%]
tests/test_versions.py::test_version_comparisons[+-_-0] PASSED           [ 76%]
tests/test_versions.py::test_version_comparisons[_-+-0] PASSED           [ 77%]
tests/test_versions.py::test_version_comparisons[1.0~rc1-1.0~rc1-0] PASSED [ 77%]
tests/test_versions.py::test_version_comparisons[1.0~rc1-1.0--1] PASSED  [ 77%]
tests/test_versions.py::test_version_comparisons[1.0-1.0~rc1-1] PASSED   [ 77%]
tests/test_versions.py::test_version_comparisons[1.0~rc1-1.0~rc2--1] PASSED [ 77%]
tests/test_versions.py::test_version_comparisons[1.0~rc2-1.0~rc1-1] PASSED [ 77%]
tests/test_versions.py::test_version_comparisons[1.0~rc1~git123-1.0~rc1~git123-0] PASSED [ 77%]
tests/test_versions.py::test_version_comparisons[1.0~rc1~git123-1.0~rc1--1] PASSED [ 77%]
tests/test_versions.py::test_version_comparisons[1.0~rc1-1.0~rc1~git123-1] PASSED [ 78%]
tests/test_versions.py::test_version_comparisons[a-a-0_1] PASSED         [ 78%]
tests/test_versions.py::test_version_comparisons[a~-a--1] PASSED         [ 78%]
tests/test_versions.py::test_version_comparisons[a~~-a--1] PASSED        [ 78%]
tests/test_versions.py::test_version_comparisons[a~~~-a--1] PASSED       [ 78%]
tests/test_versions.py::test_version_comparisons[a~~~^-a--1] PASSED      [ 78%]
tests/test_versions.py::test_version_comparisons[a^-a-1_0] PASSED        [ 78%]
tests/test_versions.py::test_version_comparisons[a^-a-1_1] PASSED        [ 78%]
tests/test_versions.py::test_version_comparisons[a^-a^-0] PASSED         [ 79%]
tests/test_versions.py::test_version_comparisons[a^-a^^--1] PASSED       [ 79%]
tests/test_versions.py::test_version_comparisons[a^b-a^^-1] PASSED       [ 79%]
tests/test_versions.py::test_version_comparisons[1.0^-1.0^-0] PASSED     [ 79%]
tests/test_versions.py::test_version_comparisons[1.0^-1.0-1] PASSED      [ 79%]
tests/test_versions.py::test_version_comparisons[1.0-1.0^--1] PASSED     [ 79%]
tests/test_versions.py::test_version_comparisons[1.0^git1-1.0^git1-0] PASSED [ 79%]
tests/test_versions.py::test_version_comparisons[1.0^git1-1.0-1] PASSED  [ 79%]
tests/test_versions.py::test_version_comparisons[1.0-1.0^git1--1] PASSED [ 80%]
tests/test_versions.py::test_version_comparisons[1.0^git1-1.0^git2--1] PASSED [ 80%]
tests/test_versions.py::test_version_comparisons[1.0^git2-1.0^git1-1] PASSED [ 80%]
tests/test_versions.py::test_version_comparisons[1.0^git1-1.01--1] PASSED [ 80%]
tests/test_versions.py::test_version_comparisons[1.01-1.0^git1-1] PASSED [ 80%]
tests/test_versions.py::test_version_comparisons[1.0^20160101-1.0^20160101-0] PASSED [ 80%]
tests/test_versions.py::test_version_comparisons[1.0^20160101-1.0.1--1] PASSED [ 80%]
tests/test_versions.py::test_version_comparisons[1.0.1-1.0^20160101-1] PASSED [ 80%]
tests/test_versions.py::test_version_comparisons[1.0^20160101^git1-1.0^20160101^git1-0] PASSED [ 81%]
tests/test_versions.py::test_version_comparisons[1.0^20160102-1.0^20160101^git1-1] PASSED [ 81%]
tests/test_versions.py::test_version_comparisons[1.0^20160101^git1-1.0^20160102--1] PASSED [ 81%]
tests/test_versions.py::test_version_comparisons[1.0~rc1^git1-1.0~rc1^git1-0] PASSED [ 81%]
tests/test_versions.py::test_version_comparisons[1.0~rc1^git1-1.0~rc1-1] PASSED [ 81%]
tests/test_versions.py::test_version_comparisons[1.0~rc1-1.0~rc1^git1--1] PASSED [ 81%]
tests/test_versions.py::test_version_comparisons[1.0^git1~pre-1.0^git1~pre-0] PASSED [ 81%]
tests/test_versions.py::test_version_comparisons[1.0^git1-1.0^git1~pre-1] PASSED [ 81%]
tests/test_versions.py::test_version_comparisons[1.0^git1~pre-1.0^git1--1] PASSED [ 82%]
tests/test_versions.py::test_version_comparisons[0-0-0] PASSED           [ 82%]
tests/test_versions.py::test_version_comparisons[0-00-0] PASSED          [ 82%]
tests/test_versions.py::test_version_comparisons[0-000-0] PASSED         [ 82%]
tests/test_versions.py::test_version_comparisons[00-000-0] PASSED        [ 82%]
tests/test_versions.py::test_version_comparisons[000-000-0] PASSED       [ 82%]
tests/test_versions.py::test_version_comparisons[00-0-0] PASSED          [ 82%]
tests/test_versions.py::test_version_comparisons[000-0-0] PASSED         [ 83%]
tests/test_versions.py::test_version_comparisons[0-0.0--1] PASSED        [ 83%]
tests/test_versions.py::test_version_comparisons[0.0-0-1] PASSED         [ 83%]
tests/test_versions.py::test_version_comparisons[0~-0--1] PASSED         [ 83%]
tests/test_versions.py::test_version_comparisons[0^-0-1] PASSED          [ 83%]
tests/test_versions.py::test_version_comparisons[0^-0^-0] PASSED         [ 83%]
tests/test_versions.py::test_version_comparisons[0^-0^~-1] PASSED        [ 83%]
tests/test_versions.py::test_version_comparisons[10.0p1-9.7p1-1] PASSED  [ 83%]
tests/test_versions.py::test_version_comparisons[9.7p1-10.0p1--1] PASSED [ 84%]
tests/test_versions.py::test_version_lt[1.0-2.0] PASSED                  [ 84%]
tests/test_versions.py::test_version_lt[2.0-2.0.1] PASSED                [ 84%]
tests/test_versions.py::test_version_lt[2.0.1-2.0.1a] PASSED             [ 84%]
tests/test_versions.py::test_version_lt[5.5p1-5.5p2] PASSED              [ 84%]
tests/test_versions.py::test_version_lt[5.5p1-5.5p10] PASSED             [ 84%]
tests/test_versions.py::test_version_lt[10xyz-10.1xyz] PASSED            [ 84%]
tests/test_versions.py::test_version_lt[xyz10-xyz10.1] PASSED            [ 84%]
tests/test_versions.py::test_version_lt[xyz.4-8] PASSED                  [ 85%]
tests/test_versions.py::test_version_lt[xyz.4-2] PASSED                  [ 85%]
tests/test_versions.py::test_version_lt[5.5p2-5.6p1] PASSED              [ 85%]
tests/test_versions.py::test_version_lt[5.6p1-6.5p1] PASSED              [ 85%]
tests/test_versions.py::test_version_lt[6.0-6.0.rc1] PASSED              [ 85%]
tests/test_versions.py::test_version_lt[10a2-10b2] PASSED                [ 85%]
tests/test_versions.py::test_version_lt[1.0a-1.0aa] PASSED               [ 85%]
tests/test_versions.py::test_version_lt[10.0001-10.0039] PASSED          [ 85%]
tests/test_versions.py::test_version_lt[4.999.9-5.0] PASSED              [ 86%]
tests/test_versions.py::test_version_lt[20101121-20101122] PASSED        [ 86%]
tests/test_versions.py::test_version_lt[2_1.-2_2] PASSED                 [ 86%]
tests/test_versions.py::test_version_lt[2..1-2_2__] PASSED               [ 86%]
tests/test_versions.py::test_version_lt[2_1-__2.2] PASSED                [ 86%]
tests/test_versions.py::test_version_lt[1.0~rc1-1.0] PASSED              [ 86%]
tests/test_versions.py::test_version_lt[1.0~rc1-1.0~rc2] PASSED          [ 86%]
tests/test_versions.py::test_version_lt[1.0~rc1~git123-1.0~rc1] PASSED   [ 86%]
tests/test_versions.py::test_version_lt[a~-a] PASSED                     [ 87%]
tests/test_versions.py::test_version_lt[a~~-a] PASSED                    [ 87%]
tests/test_versions.py::test_version_lt[a~~~-a] PASSED                   [ 87%]
tests/test_versions.py::test_version_lt[a~~~^-a] PASSED                  [ 87%]
tests/test_versions.py::test_version_lt[a^-a^^] PASSED                   [ 87%]
tests/test_versions.py::test_version_lt[1.0-1.0^] PASSED                 [ 87%]
tests/test_versions.py::test_version_lt[1.0-1.0^git1] PASSED             [ 87%]
tests/test_versions.py::test_version_lt[1.0^git1-1.0^git2] PASSED        [ 87%]
tests/test_versions.py::test_version_lt[1.0^git1-1.01] PASSED            [ 88%]
tests/test_versions.py::test_version_lt[1.0^20160101-1.0.1] PASSED       [ 88%]
tests/test_versions.py::test_version_lt[1.0^20160101^git1-1.0^20160102] PASSED [ 88%]
tests/test_versions.py::test_version_lt[1.0~rc1-1.0~rc1^git1] PASSED     [ 88%]
tests/test_versions.py::test_version_lt[1.0^git1~pre-1.0^git1] PASSED    [ 88%]
tests/test_versions.py::test_version_lt[0-0.0] PASSED                    [ 88%]
tests/test_versions.py::test_version_lt[0~-0] PASSED                     [ 88%]
tests/test_versions.py::test_version_lt[9.7p1-10.0p1] PASSED             [ 89%]
tests/test_versions.py::test_version_gt[2.0-1.0] PASSED                  [ 89%]
tests/test_versions.py::test_version_gt[2.0.1-2.0] PASSED                [ 89%]
tests/test_versions.py::test_version_gt[2.0.1a-2.0.1] PASSED             [ 89%]
tests/test_versions.py::test_version_gt[5.5p2-5.5p1] PASSED              [ 89%]
tests/test_versions.py::test_version_gt[5.5p10-5.5p1] PASSED             [ 89%]
tests/test_versions.py::test_version_gt[10.1xyz-10xyz] PASSED            [ 89%]
tests/test_versions.py::test_version_gt[xyz10.1-xyz10] PASSED            [ 89%]
tests/test_versions.py::test_version_gt[8-xyz.4] PASSED                  [ 90%]
tests/test_versions.py::test_version_gt[2-xyz.4] PASSED                  [ 90%]
tests/test_versions.py::test_version_gt[5.6p1-5.5p2] PASSED              [ 90%]
tests/test_versions.py::test_version_gt[6.5p1-5.6p1] PASSED              [ 90%]
tests/test_versions.py::test_version_gt[6.0.rc1-6.0] PASSED              [ 90%]
tests/test_versions.py::test_version_gt[10b2-10a1] PASSED                [ 90%]
tests/test_versions.py::test_version_gt[1.0aa-1.0a] PASSED               [ 90%]
tests/test_versions.py::test_version_gt[10.0039-10.0001] PASSED          [ 90%]
tests/test_versions.py::test_version_gt[5.0-4.999.9] PASSED              [ 91%]
tests/test_versions.py::test_version_gt[20101122-20101121] PASSED        [ 91%]
tests/test_versions.py::test_version_gt[2_1.-2_0] PASSED                 [ 91%]
tests/test_versions.py::test_version_gt[2..1-2_0__] PASSED               [ 91%]
tests/test_versions.py::test_version_gt[2_1-__2.0] PASSED                [ 91%]
tests/test_versions.py::test_version_gt[1.0-1.0~rc1] PASSED              [ 91%]
tests/test_versions.py::test_version_gt[1.0~rc2-1.0~rc1] PASSED          [ 91%]
tests/test_versions.py::test_version_gt[1.0~rc1-1.0~rc1~git123] PASSED   [ 91%]
tests/test_versions.py::test_version_gt[a^-a0] PASSED                    [ 92%]
tests/test_versions.py::test_version_gt[a^-a1] PASSED                    [ 92%]
tests/test_versions.py::test_version_gt[a^b-a^^] PASSED                  [ 92%]
tests/test_versions.py::test_version_gt[1.0^-1.0] PASSED                 [ 92%]
tests/test_versions.py::test_version_gt[1.0^git1-1.0] PASSED             [ 92%]
tests/test_versions.py::test_version_gt[1.0^git2-1.0^git1] PASSED        [ 92%]
tests/test_versions.py::test_version_gt[1.01-1.0^git1] PASSED            [ 92%]
tests/test_versions.py::test_version_gt[1.0.1-1.0^20160101] PASSED       [ 92%]
tests/test_versions.py::test_version_gt[1.0^20160102-1.0^20160101^git1] PASSED [ 93%]
tests/test_versions.py::test_version_gt[1.0~rc1^git1-1.0~rc1] PASSED     [ 93%]
tests/test_versions.py::test_version_gt[1.0^git1-1.0^git1~pre] PASSED    [ 93%]
tests/test_versions.py::test_version_gt[0.0-0] PASSED                    [ 93%]
tests/test_versions.py::test_version_gt[0^-0] PASSED                     [ 93%]
tests/test_versions.py::test_version_gt[0^-0^~] PASSED                   [ 93%]
tests/test_versions.py::test_version_gt[10.0p1-9.7p1] PASSED             [ 93%]
tests/test_versions.py::test_version_eq[1.0-1.0] PASSED                  [ 93%]
tests/test_versions.py::test_version_eq[2.0.1-2.0.1] PASSED              [ 94%]
tests/test_versions.py::test_version_eq[2.0.1a-2.0.1a] PASSED            [ 94%]
tests/test_versions.py::test_version_eq[5.5p1-5.5p1] PASSED              [ 94%]
tests/test_versions.py::test_version_eq[5.5p10-5.5p10] PASSED            [ 94%]
tests/test_versions.py::test_version_eq[xyz10-xyz10] PASSED              [ 94%]
tests/test_versions.py::test_version_eq[xyz.4-xyz.4] PASSED              [ 94%]
tests/test_versions.py::test_version_eq[1.0aa-1.0aa] PASSED              [ 94%]
tests/test_versions.py::test_version_eq[10.0001-10.0001] PASSED          [ 95%]
tests/test_versions.py::test_version_eq[10.0001-10.1] PASSED             [ 95%]
tests/test_versions.py::test_version_eq[10.1-10.0001] PASSED             [ 95%]
tests/test_versions.py::test_version_eq[20101121-20101121] PASSED        [ 95%]
tests/test_versions.py::test_version_eq[2_0-2_0] PASSED                  [ 95%]
tests/test_versions.py::test_version_eq[2.0-2_0] PASSED                  [ 95%]
tests/test_versions.py::test_version_eq[2_0-2.0] PASSED                  [ 95%]
tests/test_versions.py::test_version_eq[2_0.-2_0] PASSED                 [ 95%]
tests/test_versions.py::test_version_eq[2..0-2_0__] PASSED               [ 96%]
tests/test_versions.py::test_version_eq[2_0-__2.0] PASSED                [ 96%]
tests/test_versions.py::test_version_eq[a-a0] PASSED                     [ 96%]
tests/test_versions.py::test_version_eq[a+-a+] PASSED                    [ 96%]
tests/test_versions.py::test_version_eq[a+-a_] PASSED                    [ 96%]
tests/test_versions.py::test_version_eq[a_-a+] PASSED                    [ 96%]
tests/test_versions.py::test_version_eq[+a-+a] PASSED                    [ 96%]
tests/test_versions.py::test_version_eq[+a-_a] PASSED                    [ 96%]
tests/test_versions.py::test_version_eq[_a-+a] PASSED                    [ 97%]
tests/test_versions.py::test_version_eq[+_-+_] PASSED                    [ 97%]
tests/test_versions.py::test_version_eq[_+-+_] PASSED                    [ 97%]
tests/test_versions.py::test_version_eq[_+-_+] PASSED                    [ 97%]
tests/test_versions.py::test_version_eq[+-_] PASSED                      [ 97%]
tests/test_versions.py::test_version_eq[_-+] PASSED                      [ 97%]
tests/test_versions.py::test_version_eq[1.0~rc1-1.0~rc1] PASSED          [ 97%]
tests/test_versions.py::test_version_eq[1.0~rc1~git123-1.0~rc1~git123] PASSED [ 97%]
tests/test_versions.py::test_version_eq[a-a1] PASSED                     [ 98%]
tests/test_versions.py::test_version_eq[a^-a^] PASSED                    [ 98%]
tests/test_versions.py::test_version_eq[1.0^-1.0^] PASSED                [ 98%]
tests/test_versions.py::test_version_eq[1.0^git1-1.0^git1] PASSED        [ 98%]
tests/test_versions.py::test_version_eq[1.0^20160101-1.0^20160101] PASSED [ 98%]
tests/test_versions.py::test_version_eq[1.0^20160101^git1-1.0^20160101^git1] PASSED [ 98%]
tests/test_versions.py::test_version_eq[1.0~rc1^git1-1.0~rc1^git1] PASSED [ 98%]
tests/test_versions.py::test_version_eq[1.0^git1~pre-1.0^git1~pre] PASSED [ 98%]
tests/test_versions.py::test_version_eq[0-0] PASSED                      [ 99%]
tests/test_versions.py::test_version_eq[0-00] PASSED                     [ 99%]
tests/test_versions.py::test_version_eq[0-000] PASSED                    [ 99%]
tests/test_versions.py::test_version_eq[00-000] PASSED                   [ 99%]
tests/test_versions.py::test_version_eq[000-000] PASSED                  [ 99%]
tests/test_versions.py::test_version_eq[00-0] PASSED                     [ 99%]
tests/test_versions.py::test_version_eq[000-0] PASSED                    [ 99%]
tests/test_versions.py::test_version_eq[0^-0^] PASSED                    [100%]

=================================== FAILURES ===================================
________________________________ test_metadata _________________________________

differences = [<Difference zipinfo {} -- zipinfo {} []>, <Difference zipdetails --redact --walk --utc {} -- zipdetails --redact --walk --utc {} []>, <Difference dir/text -- dir/text []>]

    @skip_unless_tools_exist("zipinfo", "zipdetails")
    @skip_unless_tool_is_at_least("zipdetails", zipdetails_version, "4.004")
    @skip_unless_tool_is_at_least("perl", io_compress_zip_version, "2.212")
    def test_metadata(differences):
        assert_diff(differences[0], "zip_zipinfo_expected_diff")
>       assert_diff(differences[1], "zip_zipdetails_expected_diff")

tests/comparators/test_zip.py:88: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

difference = <Difference zipdetails --redact --walk --utc {} -- zipdetails --redact --walk --utc {} []>
filename = 'zip_zipdetails_expected_diff'

    def assert_diff(difference, filename):
        # Assign seen and expected values to local variables to improve contextual
        # information in failed tests.
        seen = difference.unified_diff
        expected = get_data(filename)
>       assert seen == expected
               ^^^^^^^^^^^^^^^^
E       AssertionError

tests/utils/data.py:64: AssertionError
______________________________ test_extra_fields _______________________________

differences2 = [<Difference bsdtar -tvf {} -- bsdtar -tvf {} []>, <Difference zipdetails --redact --walk --utc {} -- zipdetails --redact --walk --utc {} []>]

    @skip_unless_tools_exist("zipinfo", "bsdtar", "zipdetails")
    @skip_unless_tool_is_at_least("perl", io_compress_zip_version, "2.212")
    def test_extra_fields(differences2):
        assert_diff(differences2[0], "zip_bsdtar_expected_diff")
>       assert_diff(differences2[1], "zip2_zipdetails_expected_diff")

tests/comparators/test_zip.py:102: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

difference = <Difference zipdetails --redact --walk --utc {} -- zipdetails --redact --walk --utc {} []>
filename = 'zip2_zipdetails_expected_diff'

    def assert_diff(difference, filename):
        # Assign seen and expected values to local variables to improve contextual
        # information in failed tests.
        seen = difference.unified_diff
        expected = get_data(filename)
>       assert seen == expected
               ^^^^^^^^^^^^^^^^
E       AssertionError

tests/utils/data.py:64: AssertionError
=========================== short test summary info ============================
FAILED tests/comparators/test_zip.py::test_metadata - AssertionError
FAILED tests/comparators/test_zip.py::test_extra_fields - AssertionError
= 2 failed, 735 passed, 45 skipped, 6 deselected, 1 xpassed in 85.14s (0:01:25) =
```
