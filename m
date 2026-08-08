From: "71rd" <71rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.zbar: fix and rename from python3Packages.python-zbar
Date: Sat, 08 Aug 2026 18:44:23 +0000
Message-ID: <550350.rc3741346459@nixpkgs.nixlore.dev>
In-Reply-To: <550350.rc3741268463@nixpkgs.nixlore.dev>
References: <550350@nixpkgs.nixlore.dev> <550350.rc3741268463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550350#discussion_r3741346459
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -17261,7 +17251,9 @@ self: super: with self; {
>  
>    pyzabbix = callPackage ../development/python-modules/pyzabbix { };
>  
> -  pyzbar = callPackage ../development/python-modules/pyzbar { };
> +  pyzbar = callPackage ../development/python-modules/pyzbar {
> +    libzbar = pkgs.zbar;

Maybe i'm missing something, but at least the obvious approach to renaming the package inline does not work.


```
diff --git a/pkgs/development/python-modules/pyzbar/default.nix b/pkgs/development/python-modules/pyzbar/default.nix
index 3d91c626e2e4..23dc8611f6b5 100644
--- a/pkgs/development/python-modules/pyzbar/default.nix
+++ b/pkgs/development/python-modules/pyzbar/default.nix
@@ -11,7 +11,8 @@
 }:

 let
-  zbar' = zbar.override {
+  libzbar = zbar;
+  zbar' = libzbar.override {
     enableVideo = false;
     withXorg = false;
   };
```

This just leads to an error, as `zbar` appears to be shadowed.
```
       error: function 'anonymous lambda' called with unexpected arguments 'withXorg' and 'enableVideo'
       at /nix/store/jbkkrccb1alhwncwsh4vca9jih0a4sn7-source/pkgs/development/python-modules/zbar/default.nix:1:1:
            1| {
             | ^
            2|   lib,

       note: trace involved the following derivations:
       derivation 'python3.14-pyzbar-0.1.9'
```
