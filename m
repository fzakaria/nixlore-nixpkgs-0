From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/51] edk2-uefi-shell: move env variable(s) into env for structuredAttrs
Date: Mon, 09 Feb 2026 21:41:28 +0000
Message-ID: <488870.patch.4d4bad8ae5a4@nixpkgs.nixlore.dev>
In-Reply-To: <488870@nixpkgs.nixlore.dev>
References: <488870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488870/commits/4d4bad8ae5a433993d1b4c32d374bfb985b46223
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edk2-uefi-shell/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ed/edk2-uefi-shell/package.nix b/pkgs/by-name/ed/edk2-uefi-shell/package.nix
index 8853243cc597..47ad2e5196b2 100644
--- a/pkgs/by-name/ed/edk2-uefi-shell/package.nix
+++ b/pkgs/by-name/ed/edk2-uefi-shell/package.nix
@@ -23,16 +23,17 @@ edk2.mkDerivation "ShellPkg/ShellPkg.dsc" (finalAttrs: {
   ];
   strictDeps = true;
 
-  env.NIX_CFLAGS_COMPILE = toString (
-    lib.optionals stdenv.cc.isClang [
+  env = {
+    # Set explicitly to use Python 3 from nixpkgs. Otherwise, the build system will detect and try to
+    # use `/usr/bin/python3` on Darwin when sandboxing is disabled.
+    PYTHON_COMMAND = "${lib.getBin pkgsBuildHost.python3}/bin/python3";
+  }
+  // lib.optionalAttrs stdenv.cc.isClang {
+    NIX_CFLAGS_COMPILE = toString [
       "-fno-pic"
       "-Qunused-arguments"
-    ]
-  );
-
-  # Set explicitly to use Python 3 from nixpkgs. Otherwise, the build system will detect and try to
-  # use `/usr/bin/python3` on Darwin when sandboxing is disabled.
-  PYTHON_COMMAND = "${lib.getBin pkgsBuildHost.python3}/bin/python3";
+    ];
+  };
 
   # We only have a .efi file in $out which shouldn't be patched or stripped
   dontPatchELF = true;
