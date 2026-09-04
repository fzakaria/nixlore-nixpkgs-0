From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Fri, 04 Sep 2026 03:24:16 +0000
Message-ID: <557896.rc3930612023@nixpkgs.nixlore.dev>
In-Reply-To: <557896.patch.aadf094af612@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.patch.aadf094af612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r3930612023
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix b/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
> @@ -0,0 +1,586 @@
> [...]
> +    # Swift has a separate resource root from Clang, but locates the Clang
> +    # resource root via subdir or symlink.
> +    #
> +    # NOTE: We don't symlink directly here, because that'd add a run-time dep
> +    # on the full Clang compiler to every Swift executable. The copy here is
> +    # just copying the 3 symlinks inside to smaller closures.
> +    mkdir -p "''${!outputLib}/lib/swift/clang"
> +    cp -P ${lib.escapeShellArg (lib.getBin clang)}/resource-root/* "''${!outputLib}/lib/swift/clang/"

This leaves a reference to clang-lib (adds +1GB, +20% of `swift` closure). Can be addressed with:

```diff
--- a/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
@@ -375,11 +375,16 @@ stdenv.mkDerivation (finalAttrs: {
     # Swift has a separate resource root from Clang, but locates the Clang
     # resource root via subdir or symlink.
     #
-    # NOTE: We don't symlink directly here, because that'd add a run-time dep
-    # on the full Clang compiler to every Swift executable. The copy here is
-    # just copying the 3 symlinks inside to smaller closures.
+    # NOTE: We don't symlink the resource root directly here, because that'd
+    # add a run-time dependency on the full Clang compiler to every Swift
+    # executable. Keep the compiler-rt and share symlinks, but copy the
+    # builtin headers so their symlink doesn't retain the full Clang library
+    # output.
     mkdir -p "''${!outputLib}/lib/swift/clang"
     cp -P ${lib.escapeShellArg (lib.getBin clang)}/resource-root/* "''${!outputLib}/lib/swift/clang/"
+    rm "''${!outputLib}/lib/swift/clang/include"
+    cp -r ${lib.escapeShellArg (lib.getBin clang)}/resource-root/include/ \
+      "''${!outputLib}/lib/swift/clang/include"
 
     # Swift 6 installs private Swift Syntax dylibs to $lib/lib/swift/host/compiler, which `CMAKE_INSTALL_NAME_DIR`
     # mangles to the wrong paths.
```

(note the `/` at the end of src, forces link dereference)

(or `cp -rH` if you want to be more explicit).
