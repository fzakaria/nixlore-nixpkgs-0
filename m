From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: boot: Immediately fails with "Invalid or corrupt jarfile"
Date: Wed, 23 Jul 2025 21:59:02 +0000
Message-ID: <427885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427885
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

1. Run `nix run nixpkgs#boot`

Output:
`Error: Invalid or corrupt jarfile /nix/store/z4lnnw2sxsgw7ms6j3kp5ac8sg3r54k5-boot-2.7.2/bin/boot`

### Steps to reproduce

1. Run `nix run nixpkgs#boot`

### Expected behaviour

It successfully executes

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I attempted to fix the package, but I don't work with JVM things ever, so I am currently stuck. My plan was to 

1. Fix the current version
2. Bump to the newest version 

But was unable to get the first thing done.
This is just a prototype.

```patch
diff --git a/pkgs/by-name/bo/boot/package.nix b/pkgs/by-name/bo/boot/package.nix
index a89623da10..5aaa8b330b 100644
--- a/pkgs/by-name/bo/boot/package.nix
+++ b/pkgs/by-name/bo/boot/package.nix
@@ -2,30 +2,55 @@
   lib,
   stdenv,
   fetchurl,
+  makeBinaryWrapper,
   jdk,
+  jre_minimal,
+  clojure,
 }:
-
+let
+  jre = jre_minimal.override {
+    modules = [
+      "java.sql"
+      "java.management"
+      "java.naming"
+    ];
+  };
+in
 stdenv.mkDerivation rec {
   version = "2.7.2";
   pname = "boot";
 
+  dontUnpack = true;
   src = fetchurl {
-    url = "https://github.com/boot-clj/boot-bin/releases/download/${version}/boot.sh";
-    sha256 = "1hqp3xxmsj5vkym0l3blhlaq9g3w0lhjgmp37g6y3rr741znkk8c";
+    url = "https://github.com/boot-clj/boot/releases/download/${version}/boot.jar";
+    hash = "sha256-AMDXuaw5po63X8acH/+utSyDlIZRVjPSZ/KelngTz7Y=";
   };
 
-  inherit jdk;
-
-  builder = ./builder.sh;
-
-  propagatedBuildInputs = [ jdk ];
-
-  meta = with lib; {
+  nativeBuildInputs = [ jdk makeBinaryWrapper ];
+
+  installPhase = ''
+      runHook preInstall
+
+      install -Dm644 "$src" $out/share/java/boot.jar
+
+      makeWrapper ${lib.getExe jre} "$out/bin/boot" \
+        --add-flags "-cp ${clojure}/libexec/exec.jar" \
+        --add-flags "-cp $out/share/java/boot.jar boot.App"
+
+      runHook postInstall
+    '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    $out/bin/boot'';
+
+  meta = {
     description = "Build tooling for Clojure";
     mainProgram = "boot";
     homepage = "https://boot-clj.github.io/";
-    license = licenses.epl10;
-    platforms = platforms.linux ++ platforms.darwin;
-    maintainers = with maintainers; [ ragge ];
+    license = lib.licenses.epl10;
+    platforms = with lib.platforms; linux ++ darwin ++ windows;
+    maintainers = with lib.maintainers; [ ragge ];
+    sourceProvenence = [ lib.sourceTypes.binaryBytecode ];
   };
 }
```


### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.6.87.2-microsoft-standard-WSL2, NixOS, 25.11 (Xantusia), 25.11.20250720.c87b95e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0-dev
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/rsmyth/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/rsmyth/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/rsmyth/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/rsmyth/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/y86yr2pg0mxvhjxklia9hx5wiylki9vw-lix-2.94.0-dev-pre20250706-378b360/share`
 - nixpkgs: `/nix/store/pwj3vll3nsq07l35zkhd6r429m0r4h99-source`

### Notify maintainers

@ragnard 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/427885
