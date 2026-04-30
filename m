From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: 5.45 -> 5.47
Date: Thu, 30 Apr 2026 08:20:45 +0000
Message-ID: <514964.c4350814041@nixpkgs.nixlore.dev>
In-Reply-To: <514964@nixpkgs.nixlore.dev>
References: <514964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514964#issuecomment-4350814041
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, and thanks for the PR :) I should have pressed the https://github.com/user-attachments/assets/6e8bc3d7-fe74-4e7e-93af-7ebb476da2cd button to be notified of the issues being resolved.

I am afraid that [upstream zip file bug](https://bugs.astron.com/view.php?id=622) is not resolved:
```sh
$ git diff
diff --git i/pkgs/tools/misc/file/default.nix w/pkgs/tools/misc/file/default.nix
index 34f58c1f92a8..c26e2ba8f402 100644
--- i/pkgs/tools/misc/file/default.nix
+++ w/pkgs/tools/misc/file/default.nix
@@ -16,14 +16,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "file";
-  version = "5.45";
+  version = "5.47";
 
   src = fetchurl {
     urls = [
       "https://astron.com/pub/file/file-${finalAttrs.version}.tar.gz"
       "https://distfiles.macports.org/file/file-${finalAttrs.version}.tar.gz"
     ];
-    hash = "sha256-/Jf1ECm7DiyfTjv/79r2ePDgOe6HK53lwAKm0Jx4TYI=";
+    hash = "sha256-RWcv7BZctMwTWKLXa11X0ih23Ll6sWlCesOFy+HVWXo=";
   };
 
   outputs = [
@@ -32,20 +32,6 @@ stdenv.mkDerivation (finalAttrs: {
     "man"
   ];
 
-  patches = [
-    # Upstream patch to fix 32-bit tests.
-    #
-    # It is included in 5.46+, but we are not updating to it or a later version until:
-    #
-    # https://bugs.astron.com/view.php?id=622
-    # https://bugs.astron.com/view.php?id=638
-    #
-    # are resolved. See also description of the 1st bug here:
-    #
-    # https://github.com/NixOS/nixpkgs/pull/402318#issuecomment-2881163359
-    ./32-bit-time_t.patch
-  ];
-
   strictDeps = true;
   enableParallelBuilding = true;
 
$ cat /tmp/example.zip | file -
/dev/stdin: Zip archive data, at least v4.5 to extract, compression method=deflate
$ cat /tmp/example.zip | /nix/store/7v33lal4q0sd8swsq75i9zyfmkxhzzly-file-5.47/bin/file -
/dev/stdin: data
```
Opened a new upstream issue:

- https://bugs.astron.com/view.php?id=764
