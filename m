From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.*-oss: 2025.3.* -> 2026.1.*; migrate build process to bazel_8
Date: Sun, 14 Jun 2026 17:25:23 +0000
Message-ID: <531637.c4702495637@nixpkgs.nixlore.dev>
In-Reply-To: <531637@nixpkgs.nixlore.dev>
References: <531637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531637#issuecomment-4702495637
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got
```
Cannot build '/nix/store/z9i54z73j1vf1qa1m9kinc2fl0qbq4fp-idea-oss-2026.1.3.tar.gz.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/gqvypscyhb3cyqrf3rqcn68q40yadzai-idea-oss-2026.1.3.tar.gz
       Last 25 log lines:
       > 2026-06-14 17:20:45,160 [ 177199]   INFO - com.intellij.tools.build.bazel.jvmIncBuilder.BazelIncBuilder - Building //plugins/sh/copyright:copyright (rebuild requested: false)
       > 2026-06-14 17:20:45,160 [ 177199]   INFO - com.intellij.tools.build.bazel.jvmIncBuilder.BazelIncBuilder - Marking whole target for recompilation [//plugins/sh/copyright:copyright]. Changed sources: 100% (threshold 85%)
       > 2026-06-14 17:20:45,306 [ 177345]   INFO - com.intellij.tools.build.bazel.jvmIncBuilder.BazelIncBuilder - Building //platform/build-scripts/tests:tests_test_lib (rebuild requested: false)
       > 2026-06-14 17:20:45,309 [ 177348]   INFO - com.intellij.tools.build.bazel.jvmIncBuilder.BazelIncBuilder - Marking whole target for recompilation [//platform/build-scripts/tests:tests_test_lib]. Changed sources: 100% (threshold 85%)
       > 2026-06-14 17:20:45,322 [ 177361]   INFO - com.intellij.tools.build.bazel.jvmIncBuilder.BazelIncBuilder - Building //plugins/copyright:copyright_test_lib (rebuild requested: false)
       > 2026-06-14 17:20:45,323 [ 177362]   INFO - com.intellij.tools.build.bazel.jvmIncBuilder.BazelIncBuilder - Marking whole target for recompilation [//plugins/copyright:copyright_test_lib]. Changed sources: 100% (threshold 85%)
       > 2026-06-14 17:20:45,354 [ 177393]   INFO - com.intellij.tools.build.bazel.jvmIncBuilder.BazelIncBuilder - Building //python/build:build_test_lib (rebuild requested: false)
       > 2026-06-14 17:20:45,355 [ 177394]   INFO - com.intellij.tools.build.bazel.jvmIncBuilder.BazelIncBuilder - Marking whole target for recompilation [//python/build:build_test_lib]. Changed sources: 100% (threshold 85%)
       > 2026-06-14 17:20:45,372 [ 177411]   INFO - com.intellij.tools.build.bazel.jvmIncBuilder.BazelIncBuilder - Building //platform/build-scripts/icons:images-build_test_lib (rebuild requested: false)
       > 2026-06-14 17:20:45,373 [ 177412]   INFO - com.intellij.tools.build.bazel.jvmIncBuilder.BazelIncBuilder - Marking whole target for recompilation [//platform/build-scripts/icons:images-build_test_lib]. Changed sources: 100% (threshold 85%)
       > 2026-06-14 17:20:45,450 [ 177489]   INFO - com.intellij.tools.build.bazel.jvmIncBuilder.BazelIncBuilder - Building //java/java-copyright:copyright (rebuild requested: false)
       > 2026-06-14 17:20:45,451 [ 177490]   INFO - com.intellij.tools.build.bazel.jvmIncBuilder.BazelIncBuilder - Marking whole target for recompilation [//java/java-copyright:copyright]. Changed sources: 100% (threshold 85%)
       > ---8<---8<--- End of log snippet, 604392 chars omitted ---8<---8<---
       > [3,193 / 4,157] .../testrunner:testrunner; 1s disk-cache, multiplex-worker
       > Target //build:i_build_target failed to build
       > [3,194 / 4,157] checking cached actions
       > Use --verbose_failures to see the command lines of failed build steps.
       > [3,194 / 4,157] checking cached actions
       > [3,194 / 4,157] checking cached actions
       > INFO: Elapsed time: 239.285s, Critical Path: 223.25s
       > [3,194 / 4,157] checking cached actions
       > INFO: 3194 processes: 1354 internal, 342 linux-sandbox, 1498 worker.
       > [3,194 / 4,157] checking cached actions
       > ERROR: Build did NOT complete successfully
       > 
       For full logs, run:
         nix-store -l /nix/store/z9i54z73j1vf1qa1m9kinc2fl0qbq4fp-idea-oss-2026.1.3.tar.gz.drv
error: Cannot build '/nix/store/z9i54z73j1vf1qa1m9kinc2fl0qbq4fp-idea-oss-2026.1.3.tar.gz.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/gqvypscyhb3cyqrf3rqcn68q40yadzai-idea-oss-2026.1.3.tar.gz
error: Cannot build '/nix/store/cx0x7zaca4rh2afp2yi9wmb52wvinizz-idea-oss-2026.1.3.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/zjpd1ajip97qcmhnmqd1bl9js6h2qyhi-idea-oss-2026.1.3

error: Build failed due to failed dependency
error: build of '/nix/store/6d8bscn8iqqgj1wa7xv6b5y5hv0k1l2r-pycharm-oss-2026.1.2.drv', '/nix/store/cx0x7zaca4rh2afp2yi9wmb52wvinizz-idea-oss-2026.1.3.drv' failed
```
And some parts from logs
```
ERROR: /build/source/java/execution/frontend/BUILD.bazel:10:12: compile //java/execution/frontend:frontend (kt: 1, java: 0} failed: Worker process returned an unparseable WorkResponse!

Did you try to print something to stdout? Workers aren't allowed to do this, as it breaks the protocol between Bazel and the worker process.

---8<---8<--- Start of response ---8<---8<---
Not UTF-8, printing first 1024 bytes as hex
02 18 2A 02 18 2B 02 18  23 02 18 21 02 18 29 02  |..*..+.. #..!..).|
18 27 02 18 20 02 18 25  02 18 22 02 18 24 02 18  |.'.. ..% .."..$..|
26 02 18 32 02 18 2D 02  18 33 02 18 31 02 18 38  |&..2..-. .3..1..8|
02 18 3B 02 18 39 02 18  3C 02 18 3A 02 18 3F 02  |..;..9.. <..:..?.|
18 3D 02 18 30 02 18 41  02 18 43 02 18 45 02 18  |.=..0..A ..C..E..|
44 02 18 47 02 18 48 02  18 49 02 18 4A 02 18 4B  |D..G..H. .I..J..K|
```
Will see if extra build attempt changes anything
