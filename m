From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/kernel: support empty-string values via `lib.kernel.freeform ""`
Date: Tue, 09 Jun 2026 09:31:43 +0000
Message-ID: <517382.c4658401425@nixpkgs.nixlore.dev>
In-Reply-To: <517382@nixpkgs.nixlore.dev>
References: <517382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517382#issuecomment-4658401425
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @JamieMagee for investigating this. I managed to build the kernel without that `-v#` error with this diff for `nixos-raspberrypi`:
```diff
diff --git i/flake.lock w/flake.lock
index 8793b4b..b1142ed 100644
--- i/flake.lock
+++ w/flake.lock
@@ -57,16 +57,16 @@
     },
     "nixpkgs": {
       "locked": {
-        "lastModified": 1778737229,
-        "narHash": "sha256-6xWoytx8jFW4PF1GjRm/i/53trbpKGfz6zjzQGBr4cI=",
-        "owner": "NixOS",
+        "lastModified": 1780997208,
+        "narHash": "sha256-R3jeIi/5wjWJQItYcxp1E7reRjRBHCxdn7IWZZ29Ero=",
+        "owner": "doronbehar",
         "repo": "nixpkgs",
-        "rev": "d7a713c0b7e47c908258e71cba7a2d77cc8d71d5",
+        "rev": "4386af9eadecc12cd47673b881c8a8ffa154263c",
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
diff --git i/pkgs/linux-rpi/package.nix w/pkgs/linux-rpi/package.nix
index 1ce080e..afbbafb 100644
--- i/pkgs/linux-rpi/package.nix
+++ w/pkgs/linux-rpi/package.nix
@@ -25,7 +25,10 @@ let
             # specific to <name> and the arch it is being built for
             configFixup = args.fixupStructuredConfig.${name}.${arch} or { };
           in
-          configFixup // genericConfig;
+          configFixup // genericConfig // {
+            # Requires https://github.com/NixOS/nixpkgs/pull/517382
+            LOCALVERSION = lib.kernel.freeform "";
+          };
       };
     in
     {
@@ -98,12 +101,6 @@ in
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
While the diff to Nixpkgs `master` branch is (**EDIT**) **this PR as is** - the "simpler" substitution of `$buildRoot/.config` and/or `$buildRoot/include/config/auto.conf` is not working.

~~Could you please bring back that simpler substitution to `.config` file we discussed [here](https://github.com/NixOS/nixpkgs/pull/517382#discussion_r3271719583)? It was tested as in the above diffs.~~
