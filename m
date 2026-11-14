From: "r33drichards" <r33drichards@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lisp-modules: add missing native dependencies
Date: Sat, 14 Nov 2026 04:24:17 +0000
Message-ID: <587957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587957
X-GitHub-Login: r33drichards
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the native shared libraries missing from 43 Lisp package overrides. These systems fail during ASDF loading with CFFI errors such as `Unable to load foreign library` or `Unable to load any of the alternatives`.

LevelDB also needs its headers, and cl-opencl needs pkg-config, the ICD loader, and OpenCL headers for grovelling. cl-tesseract needs a packaged tessdata directory in place of its hard-coded Homebrew paths; use English data for its default directory. The lower-level tesseract-capi binding only needs the library, so its dependency excludes trained data.

Found while working through the [Nixpkgs failure dashboard](https://nfd.1l.is/) for the Hydra Zero build hackathon. Existing open Lisp fixes were checked before starting this batch; this does not include the separate zeromq fix in #587951 or duplicate the cl-mixed changes in #580810.

Changed systems (under `sbclPackages`):

`cl-cerf`, `cl-gcrypt`, `cl-geos`, `cl-libevent2`, `cl-liblinear`, `cl-libsvm`, `cl-mecab`, `cl-libiio`, `leveldb`, `lmdb`, `nlopt`, `ev`, `cl-fastcgi`, `cl-openal`, `cl-alut`, `cl-portaudio`, `cl-out123`, `cl-mpg123`, `mpg123-ffi`, `cl-rrd`, `lzlib`, `deoxybyte-gzip`, `pixman`, `libcmark`, `tesseract-capi`, `cl-tesseract`, `also-alsa`, `croatoan-ncurses`, `cl-kyoto-cabinet`, `cl-tokyo-cabinet`, `cl-geoip`, `cl-pslib`, `cl-termbox`, `cl-drm`, `cl-egl`, `cl-xkb`, `cl-wayland`, `cl-oclapi`, `cl-opencl`, `or-glpk`, `or-fann`, `or-gsl`, `glu-tessellate`.

## Things done

- [x] Built every directly changed system on aarch64-linux, using `nix-build -A sbclPackages.<name> --argstr system aarch64-linux --no-out-link` with a configured Linux builder.
- [x] Built affected dependent systems, including cl-gcrypt-test, cl-libevent2-ssl, cl-mecab-test, cl-alc, cl-openal-examples, cl-mpg123-example, lzlib-tests, deoxybyte-gzip-test, cl-sam, cl-sam-test, cmark, croatoan, croatoan-test, april-demo.ncurses, cl-tokyo-cabinet-test, cl-pslib-barcode, cl-oclapi-test, cl-opencl-utils, oclcl-examples, and or-test.
- [x] `nixfmt --check` and `git diff --check`.
- [ ] x86_64-linux build.
- [ ] nixpkgs-review.

Additional aarch64-darwin builds passed for 19 of the changed systems. Six tested bindings still fail there because of platform-specific library names: cl-cerf, cl-geos, cl-libiio, lmdb, cl-rrd, and libcmark. The remaining changed systems have not been tested on Darwin. This PR addresses Linux dependency failures; the Darwin failures remain follow-up work. Runtime test suites were not run.

AI assistance: OpenAI Codex (GPT-6) assisted with log analysis, changes, build validation, and this description. Opened as a draft for contributor review.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/587957
base-commit: c229862d3acc8d00edce49b7779a10e3d9784013
