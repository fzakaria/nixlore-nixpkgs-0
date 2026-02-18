From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pgloader: Fails to build on darwin
Date: Wed, 18 Feb 2026 14:01:05 +0000
Message-ID: <491773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491773
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Not quite sure what's going on, no version seems to be in the binary cache, as far as I can tell from hydra (not fluent with that tool yet sorry) its probably broken for some time yet, and building it errors out (see below).

### Steps to reproduce

Either, `nix run nixpkgs#pgloader -- --help` on darwin, or try to build from a checkout of nixpkgs with `nix-build --attr pgloader`.

In either case the build log fails with something like this:

```log
       >    In source-registry entry /nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl// found several entries for sb-rt - picking #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-rt.asd" over #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-rt/sb-rt.asd"
       > WARNING:
       >    In source-registry entry /nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl// found several entries for sb-simple-streams - picking #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-simple-streams.asd" over #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-simple-streams/sb-simple-streams.asd"
       > WARNING:
       >    In source-registry entry /nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl// found several entries for sb-sprof - picking #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-sprof.asd" over #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-sprof/sb-sprof.asd"
       > ;; loading system "cffi"
       > ;; loading system "cl+ssl"
       > ;; loading system "mssql"
       > ;; loading file #P"/nix/var/nix/b/5cfjaw75hnlnd3gam4sspib2xh/pgloader-bundle-3.6.9/local-projects/pgloader-3.6.9/src/hooks.lisp"
       > ;; loading system "pgloader"
       > Fatal SIMPLE-ERROR:
       >   Bug in readtable iterators or concurrent access?
       > make: *** [Makefile:47: bin/pgloader] Error 1
       For full logs, run:
         nix log /nix/store/m4x71amwfags13r9n24bzfkvqlridsa8-pgloader-3.6.9.drv
```

Not quite sure what is going on, as I have zero know-how about lisp. So... help?

### Expected behaviour

should build fine. Homebrew version seems to work, so likely a dependency issue?

### Screenshots

_No response_

### Relevant log output

```console
❯ nix-build --attr pgloader
this derivation will be built:
  /nix/store/m4x71amwfags13r9n24bzfkvqlridsa8-pgloader-3.6.9.drv
building '/nix/store/m4x71amwfags13r9n24bzfkvqlridsa8-pgloader-3.6.9.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/lfl18hrw95zx3fvmqcncq97jffn2zcnw-pgloader-bundle-3.6.9.tgz
unpacking source archive /nix/store/aw12fi241r4yx5b22wzdxk4dqxaibpys-source
source root is .
setting SOURCE_DATE_EPOCH to timestamp 1666615423 of file "./pgloader-bundle-3.6.9/local-projects/qmynd/tests/qtest.lisp"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
~/pgloader-bundle-3.6.9 ~
mkdir -p bin
sbcl --noinform --no-sysinit --no-userinit --load bundle.lisp                           \
             --eval '(asdf:load-system :buildapp)'                    \
             --eval '(buildapp:build-buildapp "bin/buildapp")'                  \
             --eval '(quit)'
; compiling file "/nix/var/nix/b/5cfjaw75hnlnd3gam4sspib2xh/pgloader-bundle-3.6.9/software/buildapp-1.5.6/package.lisp" (written 24 OCT 2022 12:43:33 PM):

; wrote /nix/var/nix/b/5cfjaw75hnlnd3gam4sspib2xh/.cache/common-lisp/sbcl-2.6.0-macosx-arm64/nix/var/nix/b/5cfjaw75hnlnd3gam4sspib2xh/pgloader-bundle-3.6.9/software/buildapp-1.5.6/package-tmpGHU3ALSV.fasl
; compilation finished in 0:00:00.001
; compiling file "/nix/var/nix/b/5cfjaw75hnlnd3gam4sspib2xh/pgloader-bundle-3.6.9/software/buildapp-1.5.6/utils.lisp" (written 24 OCT 2022 12:43:33 PM):

; wrote /nix/var/nix/b/5cfjaw75hnlnd3gam4sspib2xh/.cache/common-lisp/sbcl-2.6.0-macosx-arm64/nix/var/nix/b/5cfjaw75hnlnd3gam4sspib2xh/pgloader-bundle-3.6.9/software/buildapp-1.5.6/utils-tmpAAURSO1.fasl
; compilation finished in 0:00:00.010
; compiling file "/nix/var/nix/b/5cfjaw75hnlnd3gam4sspib2xh/pgloader-bundle-3.6.9/software/buildapp-1.5.6/asdf-files.lisp" (written 24 OCT 2022 12:43:33 PM):

; wrote /nix/var/nix/b/5cfjaw75hnlnd3gam4sspib2xh/.cache/common-lisp/sbcl-2.6.0-macosx-arm64/nix/var/nix/b/5cfjaw75hnlnd3gam4sspib2xh/pgloader-bundle-3.6.9/software/buildapp-1.5.6/asdf-files-tmp5GEXGEG5.fasl
; compilation finished in 0:00:00.001
; compiling file "/nix/var/nix/b/5cfjaw75hnlnd3gam4sspib2xh/pgloader-bundle-3.6.9/software/buildapp-1.5.6/dumper.lisp" (written 24 OCT 2022 12:43:33 PM):

; file: /nix/var/nix/b/5cfjaw75hnlnd3gam4sspib2xh/pgloader-bundle-3.6.9/software/buildapp-1.5.6/dumper.lisp
; in: DEFUN DISPATCHED-ENTRY-FORM
;     (MACROEXPAND-1 (BUILDAPP::QUIT 1))
;
; note: The first argument never returns a value.

;     (LIST
;      `(FORMAT *ERROR-OUTPUT* "Unknown dispatch name '~A', quitting~%"
;               BUILDAPP::BINARY-NAME)
;      (MACROEXPAND-1 (BUILDAPP::QUIT 1)))
;
; note: deleting unreachable code


; wrote /nix/var/nix/b/5cfjaw75hnlnd3gam4sspib2xh/.cache/common-lisp/sbcl-2.6.0-macosx-arm64/nix/var/nix/b/5cfjaw75hnlnd3gam4sspib2xh/pgloader-bundle-3.6.9/software/buildapp-1.5.6/dumper-tmpAR3FSGEY.fasl
; compilation finished in 0:00:00.005
; compiling file "/nix/var/nix/b/5cfjaw75hnlnd3gam4sspib2xh/pgloader-bundle-3.6.9/software/buildapp-1.5.6/command-line.lisp" (written 24 OCT 2022 12:43:33 PM):

; wrote /nix/var/nix/b/5cfjaw75hnlnd3gam4sspib2xh/.cache/common-lisp/sbcl-2.6.0-macosx-arm64/nix/var/nix/b/5cfjaw75hnlnd3gam4sspib2xh/pgloader-bundle-3.6.9/software/buildapp-1.5.6/command-line-tmpJAIDFZTC.fasl
; compilation finished in 0:00:00.011
; compiling file "/nix/var/nix/b/5cfjaw75hnlnd3gam4sspib2xh/pgloader-bundle-3.6.9/software/buildapp-1.5.6/buildapp.lisp" (written 24 OCT 2022 12:43:33 PM):

; wrote /nix/var/nix/b/5cfjaw75hnlnd3gam4sspib2xh/.cache/common-lisp/sbcl-2.6.0-macosx-arm64/nix/var/nix/b/5cfjaw75hnlnd3gam4sspib2xh/pgloader-bundle-3.6.9/software/buildapp-1.5.6/buildapp-tmp8V3J6PE9.fasl
; compilation finished in 0:00:00.013
;
; compilation unit finished
;   printed 2 notes
;; loading system "buildapp"
bin/buildapp      --logfile /tmp/pgloader-bundle-build.log     \
                         --require sb-posix --require sb-bsd-sockets --require sb-rotate-byte                             \
                         --sbcl sbcl                                 \
                         --asdf-tree .                                \
                         --load-system cffi                           \
                         --load-system cl+ssl                         \
                         --load-system mssql                          \
                         --load local-projects/pgloader-3.6.9/src/hooks.lisp              \
                         --load-system pgloader                    \
                         --eval '(setf pgloader.params::*version-string* "3.6.9")' \
                         --entry pgloader:main                        \
                         --dynamic-space-size 16384              \
                         --compress-core                         \
                         --output bin/pgloader.tmp
WARNING:
   In source-registry entry /nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl// found several entries for sb-aclrepl - picking #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-aclrepl.asd" over #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-aclrepl/sb-aclrepl.asd"
WARNING:
   In source-registry entry /nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl// found several entries for sb-bsd-sockets - picking #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-bsd-sockets.asd" over #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-bsd-sockets/sb-bsd-sockets.asd"
WARNING:
   In source-registry entry /nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl// found several entries for sb-capstone - picking #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-capstone.asd" over #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-capstone/sb-capstone.asd"
WARNING:
   In source-registry entry /nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl// found several entries for sb-cltl2 - picking #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-cltl2.asd" over #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-cltl2/sb-cltl2.asd"
WARNING:
   In source-registry entry /nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl// found several entries for sb-concurrency - picking #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-concurrency.asd" over #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-concurrency/sb-concurrency.asd"
WARNING:
   In source-registry entry /nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl// found several entries for sb-cover - picking #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-cover.asd" over #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-cover/sb-cover.asd"
WARNING:
   In source-registry entry /nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl// found several entries for sb-executable - picking #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-executable.asd" over #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-executable/sb-executable.asd"
WARNING:
   In source-registry entry /nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl// found several entries for sb-gmp - picking #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-gmp.asd" over #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-gmp/sb-gmp.asd"
WARNING:
   In source-registry entry /nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl// found several entries for sb-grovel - picking #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-grovel.asd" over #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-grovel/sb-grovel.asd"
WARNING:
   In source-registry entry /nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl// found several entries for sb-introspect - picking #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-introspect.asd" over #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-introspect/sb-introspect.asd"
WARNING:
   In source-registry entry /nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl// found several entries for sb-md5 - picking #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-md5.asd" over #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-md5/sb-md5.asd"
WARNING:
   In source-registry entry /nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl// found several entries for sb-mpfr - picking #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-mpfr.asd" over #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-mpfr/sb-mpfr.asd"
WARNING:
   In source-registry entry /nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl// found several entries for sb-posix - picking #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-posix.asd" over #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-posix/sb-posix.asd"
WARNING:
   In source-registry entry /nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl// found several entries for sb-queue - picking #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-queue.asd" over #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-queue/sb-queue.asd"
WARNING:
   In source-registry entry /nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl// found several entries for sb-rotate-byte - picking #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-rotate-byte.asd" over #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-rotate-byte/sb-rotate-byte.asd"
WARNING:
   In source-registry entry /nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl// found several entries for sb-rt - picking #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-rt.asd" over #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-rt/sb-rt.asd"
WARNING:
   In source-registry entry /nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl// found several entries for sb-simple-streams - picking #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-simple-streams.asd" over #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-simple-streams/sb-simple-streams.asd"
WARNING:
   In source-registry entry /nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl// found several entries for sb-sprof - picking #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-sprof.asd" over #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-sprof/sb-sprof.asd"
;; loading system "cffi"
;; loading system "cl+ssl"
;; loading system "mssql"
;; loading file #P"/nix/var/nix/b/5cfjaw75hnlnd3gam4sspib2xh/pgloader-bundle-3.6.9/local-projects/pgloader-3.6.9/src/hooks.lisp"
;; loading system "pgloader"
Fatal SIMPLE-ERROR:
  Bug in readtable iterators or concurrent access?
make: *** [Makefile:47: bin/pgloader] Error 1
error: builder for '/nix/store/m4x71amwfags13r9n24bzfkvqlridsa8-pgloader-3.6.9.drv' failed with exit code 2;
       last 25 log lines:
       >    In source-registry entry /nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl// found several entries for sb-introspect - picking #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-introspect.asd" over #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-introspect/sb-introspect.asd"
       > WARNING:
       >    In source-registry entry /nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl// found several entries for sb-md5 - picking #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-md5.asd" over #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-md5/sb-md5.asd"
       > WARNING:
       >    In source-registry entry /nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl// found several entries for sb-mpfr - picking #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-mpfr.asd" over #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-mpfr/sb-mpfr.asd"
       > WARNING:
       >    In source-registry entry /nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl// found several entries for sb-posix - picking #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-posix.asd" over #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-posix/sb-posix.asd"
       > WARNING:
       >    In source-registry entry /nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl// found several entries for sb-queue - picking #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-queue.asd" over #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-queue/sb-queue.asd"
       > WARNING:
       >    In source-registry entry /nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl// found several entries for sb-rotate-byte - picking #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-rotate-byte.asd" over #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-rotate-byte/sb-rotate-byte.asd"
       > WARNING:
       >    In source-registry entry /nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl// found several entries for sb-rt - picking #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-rt.asd" over #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-rt/sb-rt.asd"
       > WARNING:
       >    In source-registry entry /nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl// found several entries for sb-simple-streams - picking #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-simple-streams.asd" over #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-simple-streams/sb-simple-streams.asd"
       > WARNING:
       >    In source-registry entry /nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl// found several entries for sb-sprof - picking #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-sprof.asd" over #P"/nix/store/d7qr1a1dif0r1aifq87pjnyhr9xlsz4k-sbcl-2.6.0/lib/sbcl/contrib/sb-sprof/sb-sprof.asd"
       > ;; loading system "cffi"
       > ;; loading system "cl+ssl"
       > ;; loading system "mssql"
       > ;; loading file #P"/nix/var/nix/b/5cfjaw75hnlnd3gam4sspib2xh/pgloader-bundle-3.6.9/local-projects/pgloader-3.6.9/src/hooks.lisp"
       > ;; loading system "pgloader"
       > Fatal SIMPLE-ERROR:
       >   Bug in readtable iterators or concurrent access?
       > make: *** [Makefile:47: bin/pgloader] Error 1
       For full logs, run:
         nix log /nix/store/m4x71amwfags13r9n24bzfkvqlridsa8-pgloader-3.6.9.drv
```

### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
fetching path input 'path:/nix/store/vcd1brksxy9j2gxrsdmzph5hvq649pvr-source'
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.3.0, macOS 26.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: aarch64-darwin
Additional system types: aarch64-darwin, x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/dwt/.config/nix/nix.conf:/Users/dwt/.nix-profile/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/k6mzqp2rlslwjjvn0y68spav1q4qw7hl-lix-2.94.0/share`
 - nixpkgs: `/nix/store/vcd1brksxy9j2gxrsdmzph5hvq649pvr-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/491773
