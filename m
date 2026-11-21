From: "adomixaszvers" <adomixaszvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: intellij-idea: 2026.3 version does not load libraries from jna.library.path
Date: Sat, 21 Nov 2026 13:15:15 +0000
Message-ID: <591300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/591300
X-GitHub-Login: adomixaszvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When I try to open a table in database window the programs asks me for a password because it cannot open libsecret-1.so.0.

### Steps to reproduce

1. Go to Appearance & Behavior -> System Settings -> Passwords
2. Make sure `In native Keychain` is selected
3. Click `Okay`
4. Go to any toolbar which requires credentials. For example, click a table in database toolbar
5. It asks for a password and shows a notification `Cannot use native keychain`, `In-memory password storage will be used.`
6. `~/.cache/JetBrains/IntelliJIdea2026.3/log/idea.log` contains similar stacktrace like I posted below.

### Minimal reproducer
```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/0bb8272318b4ca41bf0edc6224df3e3e3046b70d";

  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
        config =
          { lib, ... }:
          {
            allowUnfreePredicate =
              pkg:
              builtins.elem (lib.getName pkg) [
                "intellij-idea"
              ];
          };
      };
    in
    {
      packages.${system}.default = pkgs.intellij-idea;
    };
}
```
### Expected behaviour

Intellij should load required libraries.

### Screenshots

_No response_

### Relevant log output
```console
2026-11-20 19:07:44,869 [ 659442] SEVERE - #c.i.o.a.i.ExceptionsKt - Unhandled exception in ExecutionInitiator(USER)
java.lang.NoClassDefFoundError: Could not initialize class com.intellij.credentialStore.SecretCredentialStore
        at com.intellij.credentialStore.LinuxCredentialStoreFactory.create(NativeCredentialStoreWrapper.kt:134)
        at com.intellij.ide.passwordSafe.impl.PasswordSafeImplKt.createPersistentCredentialStore(PasswordSafeImpl.kt:256)
        at com.intellij.credentialStore.PasswordSafeConfigurableUi.doApply$lambda$0(PasswordSafeConfigurable.kt:168)
        at com.intellij.credentialStore.PasswordSafeConfigurableUi$runUnderModalProgress$1$1.invokeSuspend(PasswordSafeConfigurable.kt:269)
        at kotlin.coroutines.jvm.internal.BaseContinuationImpl.resumeWith(ContinuationImpl.kt:34)
        at kotlinx.coroutines.DispatchedTask.run(DispatchedTask.kt:100)
        at kotlinx.coroutines.internal.SoftLimitedDispatcher$Worker.run(SoftLimitedDispatcher.kt:171)
        at kotlinx.coroutines.scheduling.TaskImpl.run(Tasks.kt:100)
        at kotlinx.coroutines.scheduling.CoroutineScheduler.runSafely(CoroutineScheduler.kt:725)
        at kotlinx.coroutines.scheduling.CoroutineScheduler$Worker.executeTask(CoroutineScheduler.kt:1277)
        at kotlinx.coroutines.scheduling.CoroutineScheduler$Worker.runWorker(CoroutineScheduler.kt:890)
        at kotlinx.coroutines.scheduling.CoroutineScheduler$Worker.run(CoroutineScheduler.kt:877)
Caused by: java.lang.ExceptionInInitializerError: Exception java.lang.UnsatisfiedLinkError: libsecret-1.so.0: Cannot open library: libsecret-1.so.0 [in thread "AWT-EventQueue-0"]
        at com.intellij.credentialStore.linux.LibSecret$Handles.load(LibSecret.java:223)
        at com.intellij.credentialStore.linux.LibSecret$Handles.<clinit>(LibSecret.java:215)
        at com.intellij.credentialStore.linux.LibSecret.dbusErrorQuark(LibSecret.java:50)
        at com.intellij.credentialStore.SecretCredentialStore.<clinit>(linuxSecretLibrary.kt:24)
        at com.intellij.credentialStore.LinuxCredentialStoreFactory.create(NativeCredentialStoreWrapper.kt:134)
        at com.intellij.ide.passwordSafe.impl.PasswordSafeImplKt.createPersistentCredentialStore(PasswordSafeImpl.kt:256)
        at com.intellij.ide.passwordSafe.impl.BasePasswordSafe.computeProvider(PasswordSafeImpl.kt:205)
        at com.intellij.ide.passwordSafe.impl.BasePasswordSafe._currentProvider$lambda$0(PasswordSafeImpl.kt:56)
        at com.intellij.util.concurrency.SynchronizedClearableLazy._get_value_$lambda$0$0(SynchronizedClearableLazy.kt:41)
        at java.base/java.util.concurrent.atomic.AtomicReference.updateAndGet(AtomicReference.java:206)
        at com.intellij.util.concurrency.SynchronizedClearableLazy.getValue(SynchronizedClearableLazy.kt:40)
        at com.intellij.ide.passwordSafe.impl.BasePasswordSafe.getCurrentProvider(PasswordSafeImpl.kt:62)
        at com.intellij.ide.passwordSafe.impl.BasePasswordSafe.get(PasswordSafeImpl.kt:109)
        at com.intellij.database.access.DbCredentialManager.getImpl(DbCredentialManager.kt:25)
        at com.intellij.database.access.DbCredentialManager.getPassword(DbCredentialManager.kt:15)
        at com.intellij.database.access.DatabaseCredentials.loadPassword(DatabaseCredentials.kt:30)
        at com.intellij.database.access.DatabaseCredentials.loadPassword$default(DatabaseCredentials.kt:27)
```
### Additional context

Jetbrains announced that they are migrating from JNA to FFM [IntelliJ Platform transition from JNA to FFM for native access](https://platform.jetbrains.com/t/intellij-platform-transition-from-jna-to-ffm-for-native-access/5124). So it seems that libraries are not loaded from `jna.library.path` https://github.com/NixOS/nixpkgs/blob/0a9b4fa14e814a772865863be650b6c6fb383f84/pkgs/applications/editors/jetbrains/builder/linux.nix#L165-L172 . I have tried fixing it myself and it fixed the issue.
```diff
diff --git a/pkgs/by-name/in/intellij-idea/package.nix b/pkgs/by-name/in/intellij-idea/package.nix
index 1aa174138f8c..a711224e85f9 100644
--- a/pkgs/by-name/in/intellij-idea/package.nix
+++ b/pkgs/by-name/in/intellij-idea/package.nix
@@ -1,14 +1,18 @@
 {
   # keep-sorted start
+  e2fsprogs,
   fetchurl,
   fsnotifier,
   jetbrains,
   jetbrains-libdbm,
   lib,
+  libnotify,
+  libsecret,
   lldb,
   maven,
   musl,
   stdenv,
+  udev,
   zlib,
   # keep-sorted end
 }:
@@ -35,7 +39,15 @@ jetbrains.mkJetBrainsProduct {
     else
       null;
 
-  extraLdPath = [ zlib ];
+  extraLdPath = [
+    # keep-sorted start
+    e2fsprogs
+    libnotify
+    libsecret
+    udev
+    zlib
+    # keep-sorted end
+  ];
   extraWrapperArgs = [
     ''--set M2_HOME "${maven}/maven"''
     ''--set M2 "${maven}/maven/bin"''
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.64, NixOS, 26.11 (Zokor), 26.11.20261119.0bb8272`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/3i54wh5sxp6di244nvhll30wvx36ycjy-source`

### Notify maintainers

@gytis-ivaskevicius
@tymscar
@theCapypara
@jamesward

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/591300
