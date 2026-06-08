From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/kernel: support empty-string values via `lib.kernel.freeform ""`
Date: Mon, 08 Jun 2026 07:38:33 +0000
Message-ID: <517382.c4646430511@nixpkgs.nixlore.dev>
In-Reply-To: <517382@nixpkgs.nixlore.dev>
References: <517382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517382#issuecomment-4646430511
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still not working:

```
Error: modDirVersion 6.12.87 specified in the Nix expression is wrong, it should be: 6.12.87-v8
```


With this `nixos-raspberrypi` diff:

```diff
diff --git i/flake.lock w/flake.lock
index 8793b4b..172ac65 100644
--- i/flake.lock
+++ w/flake.lock
@@ -57,16 +57,16 @@
     },
     "nixpkgs": {
       "locked": {
-        "lastModified": 1778737229,
-        "narHash": "sha256-6xWoytx8jFW4PF1GjRm/i/53trbpKGfz6zjzQGBr4cI=",
-        "owner": "NixOS",
+        "lastModified": 1780903365,
+        "narHash": "sha256-ooWyCnDTd780PBIJSspLxZ8mFjzmucl4K5aW2BQMxBk=",
+        "owner": "doronbehar",
         "repo": "nixpkgs",
-        "rev": "d7a713c0b7e47c908258e71cba7a2d77cc8d71d5",
+        "rev": "6e402ddd20ac144d8f225fbc1d1dbb5d4f7a5c45",
         "type": "github"
       },
       "original": {
-        "owner": "NixOS",
-        "ref": "nixos-25.11",
+        "owner": "doronbehar",
+        "ref": "tmp/jamieMagee-kernel-config@master",
         "repo": "nixpkgs",
         "type": "github"
       }
diff --git i/flake.nix w/flake.nix
index 0e10e90..3e087cd 100644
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
+    nixpkgs.url = "github:doronbehar/nixpkgs/tmp/jamieMagee-kernel-config@master";
 
     argononed = {
       # url = "git+file:../argononed?shallow=1";
diff --git i/pkgs/linux-rpi/kernels.nix w/pkgs/linux-rpi/kernels.nix
index f08a776..bf903ad 100644
--- i/pkgs/linux-rpi/kernels.nix
+++ w/pkgs/linux-rpi/kernels.nix
@@ -63,6 +63,8 @@ listToAttrsWLVer [
             NFS_V4 = yes; # =module in nixos;
             NLS_CODEPAGE_437 = mkKernelOverride yes; # =module in nixos;
             ROOT_NFS = yes;
+            # Requires https://github.com/NixOS/nixpkgs/pull/517382
+            LOCALVERSION = freeform "";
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

Now I notice that the `postConfigure` hook I delete mentions `-v7`, while the error refers to `-v8` - not sure if that's a clue to what's wrong here.
