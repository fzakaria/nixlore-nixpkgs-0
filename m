From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/kernel: support empty-string values via `lib.kernel.freeform ""`
Date: Wed, 27 May 2026 13:15:46 +0000
Message-ID: <517382.r4372613573@nixpkgs.nixlore.dev>
In-Reply-To: <517382@nixpkgs.nixlore.dev>
References: <517382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517382#pullrequestreview-4372613573
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes look good but maybe something got broken at some point - I tested with the following change to [`nixos-raspberrypi`](https://github.com/nvmd/nixos-raspberrypi):

```diff
diff --git i/flake.lock w/flake.lock
index 8793b4b..f41edc3 100644
--- i/flake.lock
+++ w/flake.lock
@@ -57,16 +57,16 @@
     },
     "nixpkgs": {
       "locked": {
-        "lastModified": 1778737229,
-        "narHash": "sha256-6xWoytx8jFW4PF1GjRm/i/53trbpKGfz6zjzQGBr4cI=",
-        "owner": "NixOS",
+        "lastModified": 1779887054,
+        "narHash": "sha256-qJ1s23xZwPREMIBIpt7TA1ITXE1Vu/g8uYHK/KTWRSI=",
+        "owner": "doronbehar",
         "repo": "nixpkgs",
-        "rev": "d7a713c0b7e47c908258e71cba7a2d77cc8d71d5",
+        "rev": "00fac792b1f67a1d91395d21c3a45b5805962b45",
         "type": "github"
       },
       "original": {
-        "owner": "NixOS",
-        "ref": "nixos-25.11",
+        "owner": "doronbehar",
+        "ref": "jamieMagee-kernel-config@master",
         "repo": "nixpkgs",
         "type": "github"
       }
diff --git i/flake.nix w/flake.nix
index 0e10e90..2ef4591 100644
--- i/flake.nix
+++ w/flake.nix
@@ -1,18 +1,18 @@
 {
   description = "Flake for RaspberryPi support on NixOS";
 
-  nixConfig = {
-    extra-substituters = [
-      "https://nixos-raspberrypi.cachix.org"
-    ];
-    extra-trusted-public-keys = [
-      "nixos-raspberrypi.cachix.org-1:4iMO9LXa8BqhU+Rpg6LQKiGa2lsNh/j2oiYLNOQ5sPI="
-    ];
-    connect-timeout = 5;
-  };
+  #nixConfig = {
+  #  extra-substituters = [
+  #    "https://nixos-raspberrypi.cachix.org"
+  #  ];
+  #  extra-trusted-public-keys = [
+  #    "nixos-raspberrypi.cachix.org-1:4iMO9LXa8BqhU+Rpg6LQKiGa2lsNh/j2oiYLNOQ5sPI="
+  #  ];
+  #  connect-timeout = 5;
+  #};
 
   inputs = {
-    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";
+    nixpkgs.url = "github:doronbehar/nixpkgs/jamieMagee-kernel-config@master";
 
     argononed = {
       # url = "git+file:../argononed?shallow=1";
diff --git i/pkgs/linux-rpi/kernels.nix w/pkgs/linux-rpi/kernels.nix
index f08a776..1b15b58 100644
--- i/pkgs/linux-rpi/kernels.nix
+++ w/pkgs/linux-rpi/kernels.nix
@@ -63,6 +63,8 @@ listToAttrsWLVer [
             NFS_V4 = yes; # =module in nixos;
             NLS_CODEPAGE_437 = mkKernelOverride yes; # =module in nixos;
             ROOT_NFS = yes;
+            # Requires https://github.com/NixOS/nixpkgs/pull/517382
+            CONFIG_LOCALVERSION="";
             # UEVENT_HELPER = yes;
             # UNICODE = module; # =y in nixos
             # USB_SERIAL = module ; # =yes in nixos;
diff --git i/pkgs/linux-rpi/package.nix w/pkgs/linux-rpi/package.nix
index 1ce080e..97c11be 100644
--- i/pkgs/linux-rpi/package.nix
+++ w/pkgs/linux-rpi/package.nix
@@ -98,12 +98,6 @@ in
   // (args.argsOverride or { })
 )).overrideAttrs
   {
-    postConfigure = ''
-      # The v7 defconfig has this set to '-v7' which screws up our modDirVersion.
-      sed -i $buildRoot/.config -e 's/^CONFIG_LOCALVERSION=.*/CONFIG_LOCALVERSION=""/'
-      sed -i $buildRoot/include/config/auto.conf -e 's/^CONFIG_LOCALVERSION=.*/CONFIG_LOCALVERSION=""/'
-    '';
-
     postFixup =
       let
         armArch = if stdenv.isAarch64 then "arm64" else "arm";
```

And the following command (inside `nixos-raspberrypi`): 

```sh
nix build -Lf. packages.aarch64-linux.linux-rpi3
```

And got:

```
Error: modDirVersion 6.12.87 specified in the Nix expression is wrong, it should be: 6.12.87-v8
```

Where the nixpkgs fork is this PR merged upon branch `master`:

- github.com/NixOS/nixpkgs/compare/master...doronbehar:jamieMagee-kernel-config@master
