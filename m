From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] sparrow: 2.4.2 -> 2.5.3, fix native library loading, fix cross compilation
Date: Tue, 04 Aug 2026 08:50:31 +0000
Message-ID: <549066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549066
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This supersedes #524622

- Update Sparrow to the latest version
- Add myself as maintainer
- Fix missing library warnings
- Split the nativeBuildInputs and the buildInputs, which causes cross-compilation to fail.

Logs before the fix
```log
nix run .#sparrow
WARNING: Unknown module: centerdevice.nsmenufx specified to --add-opens
WARNING: Unknown module: centerdevice.nsmenufx specified to --add-opens
WARNING: Unknown module: centerdevice.nsmenufx specified to --add-opens
WARNING: Unknown module: centerdevice.nsmenufx specified to --add-opens
WARNING: Unknown module: centerdevice.nsmenufx specified to --add-opens
2026-06-16 11:34:59,547 ERROR Error loading libsecp256k1 library
java.io.FileNotFoundException: File /native/linux/x64/libsecp256k1.so was not found inside JAR.
        at com.sparrowwallet.drongo/com.sparrowwallet.drongo.NativeUtils.loadLibraryFromJar(Unknown Source)
        at com.sparrowwallet.drongo/org.bitcoin.Secp256k1Context.loadLibrary(Unknown Source)
        at com.sparrowwallet.drongo/org.bitcoin.Secp256k1Context.<clinit>(Unknown Source)
        at com.sparrowwallet.drongo/com.sparrowwallet.drongo.crypto.ECKey.publicPointFromPrivate(Unknown Source)
        at com.sparrowwallet.drongo/com.sparrowwallet.drongo.crypto.ECKey.fromPrivate(Unknown Source)
        at com.sparrowwallet.drongo/com.sparrowwallet.drongo.crypto.ECKey.fromPrivate(Unknown Source)
        at com.sparrowwallet.drongo/com.sparrowwallet.drongo.crypto.ECKey.fromPrivate(Unknown Source)
        at com.sparrowwallet.sparrow/com.sparrowwallet.sparrow.io.Storage.<clinit>(Unknown Source)
        at com.sparrowwallet.sparrow/com.sparrowwallet.sparrow.SparrowWallet.main(Unknown Source)
WARNING: A restricted method in java.lang.System has been called
WARNING: java.lang.System::load has been called by com.sun.glass.utils.NativeLibLoader in module javafx.graphics (jrt:/javafx.graphics)
WARNING: Use --enable-native-access=javafx.graphics to avoid a warning for callers in this module
WARNING: Restricted methods will be blocked in a future release unless native access is enabled


(java:172247): Gdk-WARNING **: 11:35:02.319: XSetErrorHandler() called with a GDK error trap pushed. Don't do that.
2026-06-16 11:35:02,381 ERROR Error enumerating USB devices
org.hid4java.HidException: Hidapi did not initialise: Native library (com/sun/jna/linux-x86-64/libjnidispatch.so) not found in resource path ()
        at org.hid4java@0.8.1/org.hid4java.HidDeviceManager.<init>(Unknown Source)
        at org.hid4java@0.8.1/org.hid4java.HidServices.<init>(Unknown Source)
        at org.hid4java@0.8.1/org.hid4java.HidManager.getHidServices(Unknown Source)
        at com.sparrowwallet.lark/com.sparrowwallet.lark.Lark.enumerateHidClients(Unknown Source)
        at com.sparrowwallet.lark/com.sparrowwallet.lark.Lark.enumerate(Unknown Source)
        at com.sparrowwallet.lark/com.sparrowwallet.lark.Lark.enumerate(Unknown Source)
        at com.sparrowwallet.lark/com.sparrowwallet.lark.Lark.enumerate(Unknown Source)
        at com.sparrowwallet.sparrow/com.sparrowwallet.sparrow.io.Hwi.enumerateUsb(Unknown Source)
        at com.sparrowwallet.sparrow/com.sparrowwallet.sparrow.io.Hwi.enumerate(Unknown Source)
        at com.sparrowwallet.sparrow/com.sparrowwallet.sparrow.io.Hwi$ScheduledEnumerateService$1.call(Unknown Source)
        at com.sparrowwallet.sparrow/com.sparrowwallet.sparrow.io.Hwi$ScheduledEnumerateService$1.call(Unknown Source)
        at javafx.graphics/javafx.concurrent.Task$TaskCallable.call(Task.java:1407)
        at java.base/java.util.concurrent.FutureTask.run(FutureTask.java:328)
        at javafx.graphics/javafx.concurrent.Service.lambda$executeTask$4(Service.java:714)
        at java.base/java.util.concurrent.ThreadPoolExecutor.runWorker(ThreadPoolExecutor.java:1090)
        at java.base/java.util.concurrent.ThreadPoolExecutor$Worker.run(ThreadPoolExecutor.java:614)
        at java.base/java.lang.Thread.run(Thread.java:1474)
Caused by: java.lang.UnsatisfiedLinkError: Native library (com/sun/jna/linux-x86-64/libjnidispatch.so) not found in resource path ()
        at com.sparrowwallet.merged.module@2.5.2/com.sun.jna.Native.loadNativeDispatchLibraryFromClasspath(Unknown Source)
        at com.sparrowwallet.merged.module@2.5.2/com.sun.jna.Native.loadNativeDispatchLibrary(Unknown Source)
        at com.sparrowwallet.merged.module@2.5.2/com.sun.jna.Native.<clinit>(Unknown Source)
        at org.hid4java@0.8.1/org.hid4java.jna.HidrawHidApiLibrary.<clinit>(Unknown Source)
        at org.hid4java@0.8.1/org.hid4java.jna.HidApi.init(Unknown Source)
        ... 17 common frames omitted
```
The error in the logs was because upstream's jpackage build ships these as loose .so files in lib/runtime/lib/ (implicitly on java.home for the bundled JVM).
So to fix:
- I copy the loose native libs out of lib/runtime/lib/ into a  native-libs output, added to LD_LIBRARY_PATH in the launcher.
- For libsecp256k1/libjnidispatch/libhidapi*/libusb4java, which check  java.home + jar-resource extraction only (ignoring LD_LIBRARY_PATH/java.library.path), inject the file directly at the module resource path each loader expects
- Restore --enable-native-access for the relevant modules   (com.sparrowwallet.drongo, com.sparrowwallet.merged.module,  javafx.graphics, com.fazecast.jSerialComm, org.usb4java), matching upstream's build.gradle

I tested to open Sparrow and view my wallet. But I cannot do a transaction as my cold wallet is not with me, so if someone else could confirm that it works as expected, it would be welcome.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/549066
base-commit: f036d8eaf79a567b6b06691b8ec114a1077a7ecd
