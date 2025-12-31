From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: android-translation-layer with cuda
Date: Wed, 31 Dec 2025 13:04:21 +0000
Message-ID: <475596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475596
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Steps to reproduce

use nixos-unstable-small enable global cudaSupport on nixpkgs

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

hydra search doesn't work for me. 500

### Relevant log output

```console
android-translation-layer> ../src/api-impl/android/database/sqlite/SQLiteReadOnlyDatabaseException.java:23: warning: [serial] serializable class SQLiteReadOnlyDatabaseException has no definition of serialVersionUID
android-translation-layer> public class SQLiteReadOnlyDatabaseException extends SQLiteException {
android-translation-layer>        ^
android-translation-layer> ../src/api-impl/android/database/sqlite/SQLiteTableLockedException.java:23: warning: [serial] serializable class SQLiteTableLockedException has no definition of serialVersionUID
android-translation-layer> public class SQLiteTableLockedException extends SQLiteException {
android-translation-layer>        ^
android-translation-layer> Note: Some input files use or override a deprecated API.
android-translation-layer> Note: Recompile with -Xlint:deprecation for details.
android-translation-layer> Note: Some input files additionally use unchecked or unsafe operations.
android-translation-layer> 100 warnings
android-translation-layer> only showing the first 100 warnings, of 197 total; use -Xmaxwarns if you would like to see more
android-translation-layer> [49/115] Compiling C object libtranslation_layer_main.so.p/src_api-impl-jni_android_util_Log.c.o
android-translation-layer> ninja: build stopped: subcommand failed.
X-Restart-Triggers-systemd-udevd> building '/nix/store/n99p6hhmhj46xvmaxyb55j0waxx42gik-X-Restart-Triggers-systemd-udevd.drv'
error: Cannot build '/nix/store/p4051y6m6add80qh9jzlbdmshzy9q9a1-android-translation-layer-0-unstable-2025-09-14.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/gx1k66lnkb5qaa87vpw1wkxq4gckkj3b-android-translation-layer-0-unstable-2025-09-14




❯ nix log /nix/store/p4051y6m6add80qh9jzlbdmshzy9q9a1-android-translation-layer-0-unstable-2025-09-14.drv|grep error
../src/api-impl-jni/generated_headers/android_opengl_GLES20.h:5: error: unterminated #ifndef
../src/api-impl-jni/generated_headers/android_opengl_GLES20.h:988:4: error: unknown type name 'JNIEn'; did you mean 'JNIEnv'?
```

### Additional context

https://github.com/NixOS/nixpkgs/issues/475479

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2-cachyos, NixOS, 26.05 (Yarara), 26.05.20251228.c0b0e0f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/xzl5dhddgjxp2p18h5qpkhvlkp8128j1-source`



### Notify maintainers

@onny

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/475596
