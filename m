From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: low-hanging fruits / cleanups
Date: Sat, 01 Nov 2025 21:43:18 +0000
Message-ID: <448835.c3476882817@nixpkgs.nixlore.dev>
In-Reply-To: <448835@nixpkgs.nixlore.dev>
References: <448835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448835#issuecomment-3476882817
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking a bit more into the problem, I'm not sure the `pos` change is correct.

Before (cf3f5c4def3c):

```
nix-repl> linux_latest.meta.position
".../pkgs/os-specific/linux/kernel/mainline.nix:34"
nix-repl> linux_rpi0.meta.position
".../pkgs/os-specific/linux/kernel/linux-rpi.nix:20"

```

After (2fb006b87f04c4d3bdf08cfdbc7fab9c13d94a15):

```
nix-repl> linux_latest.meta.position
".../pkgs/os-specific/linux/kernel/build.nix:558"
nix-repl> linux_rpi0.meta.position
".../pkgs/os-specific/linux/kernel/build.nix:558"
```

* * *

Not sure if I'm missing a side-effect that this would cause elsewhere, but both this and my issue can be solved with only the `pos` bits from before

```diff
diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index da50861fb459..4ec0c63cb761 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -51,6 +51,8 @@ lib.makeOverridable (
     version,
     # The kernel pname (should be set for variants)
     pname ? "linux",
+    # Position of the Linux build expression
+    pos ? null,
     # Additional kernel make flags
     extraMakeFlags ? [ ],
     # The name of the kernel module directory
@@ -551,6 +553,8 @@ lib.makeOverridable (
 
     karch = stdenv.hostPlatform.linuxArch;
 
+    pos = lib.optionalDrvAttr (pos != null) pos;
+
     meta = {
       # https://github.com/NixOS/nixpkgs/pull/345534#issuecomment-2391238381
       broken = withRust && lib.versionOlder version "6.12";
diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 8eecd334df70..456e9052d5c2 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -293,6 +293,7 @@ let
           configfile
           modDirVersion
           ;
+        pos = builtins.unsafeGetAttrPos "version" args;
 
         config = {
           CONFIG_MODULES = "y";
```

* * *

I'm thinking that my thinking is right :thinking: :thought_balloon: and the change is not correct.

```
nix-repl> pkgs.linux_jovian.meta.position
".../Jovian-NixOS/pkgs/linux-jovian/default.nix:11"

nix-repl> :r # after updating the Nixpkgs input

nix-repl> pkgs.linux_jovian.meta.position
"/nix/store/xjjq52iwslhz6lbc621a31v0nfdhr5ks-source/pkgs/os-specific/linux/kernel/build.nix:558"
```

The following rationale was used:

> This is long obsolete **since the versions are maintained in a JSON file now**. Also, the kernel team is listed as owner in the ci/OWNERS file for the entire subtree, so we definitely get pinged by CI nowadays.

While this is true for mainline, this won't be true for other kernels. So it's still worthwhile to have the appropriate origin listed. Whether in-tree or out-of-tree.

(And it's convenient as we can ignore the root cause of the `stdenv.mkDerivation`-based `pos` infrec.)
