From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparrow: 2.4.2 -> 2.5.2
Date: Tue, 16 Jun 2026 04:36:21 +0000
Message-ID: <524622.c4715023925@nixpkgs.nixlore.dev>
In-Reply-To: <524622@nixpkgs.nixlore.dev>
References: <524622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524622#issuecomment-4715023925
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got those error/warnings when running :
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
However, everything seems to work fine; it loaded my transaction with my bitcoin node. Don't have my cold wallet on me to try to sign a transaction.
