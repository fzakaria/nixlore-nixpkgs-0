From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Fri, 04 Sep 2026 01:39:38 +0000
Message-ID: <557896.rc3930155879@nixpkgs.nixlore.dev>
In-Reply-To: <557896.patch.aadf094af612@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.patch.aadf094af612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r3930155879
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix
> @@ -0,0 +1,154 @@
> [...]
> +                (lib.cmakeFeature "LLDB_SWIFT_LIBS" "${lib.getDev stdlib}/lib/swift")
> +              ]
> +              ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +                (lib.cmakeFeature "CMAKE_LINKER_TYPE" "LLD") # Darwin fails to link correctly using ld64 (see above).
> +              ];
> +
> +            # Make sure LLDB can find the Swift compiler shared libraries.
> +            postInstall =

I was looking at the closure size for `swift` and found there are some duplicate files in `lldb` which comprise ~50% of the package. This change reduces the size of `swift` closure by >10% (-520MB). Confirmed - on darwin - `lldb` still works with this cleanup applied:
```diff
--- a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix
+++ b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix

@@ -121,6 +123,10 @@ in
                     fi
                   done < <(find "''${!output}" -type f -print0)
                 done
+              ''
+              + ''
+                rm -rf "$out/lib/lldb/swift"
+                ln -s ${lib.escapeShellArg swiftc.out}/lib/swift "$out/lib/lldb/swift"
               '';
           });
         in

```
