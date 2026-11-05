From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swift: ensure there is enough room for install names on Darwin
Date: Thu, 05 Nov 2026 13:10:46 +0000
Message-ID: <583610.patch.9a25b3efabd3@nixpkgs.nixlore.dev>
In-Reply-To: <583610@nixpkgs.nixlore.dev>
References: <583610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583610/commits/9a25b3efabd3d8ae494f9dbf2a9afe8c52ba2487
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to make sure there’s enough space in the binary for the new
install name when installing the dylibs and updating references to them.
Otherwise, it can fail. While this is only affecting Swift 6.4 on Hydra,
the change is also being applied to 6.2 just in case the failure happens
intermittently and just hasn’t affected 6.2 yet.
---
 .../compilers/swift/by-name/sw/swiftc/package.nix            | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix b/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
index 706a5503ac9e..f73776fdc387 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
@@ -327,6 +327,11 @@ stdenv.mkDerivation (finalAttrs: {
       # dependent packages to require a linker plugin to read the LLVM bitcode.
       ++ lib.optionals (bootstrapStage == 2 && stdenv.hostPlatform.isElf) [ "-ffat-lto-objects" ]
     );
+  }
+  // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    # Avoid the following error when running `install_name_tool`:
+    #    changing install names or rpaths can't be redone for: <some exe> (for architecture arm64) because larger updated load commands do not fit
+    NIX_LDFLAGS = "-headerpad_max_install_names";
   };
 
   preConfigure =
