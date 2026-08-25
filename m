From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devin-desktop: fix post-launch errors by using original wrapped binaries
Date: Tue, 25 Aug 2026 17:47:00 +0000
Message-ID: <556468.patch.b3ed976b8a30@nixpkgs.nixlore.dev>
In-Reply-To: <556468@nixpkgs.nixlore.dev>
References: <556468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556468/commits/b3ed976b8a300daf12ad82429a75fe53acad1e47
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e99424bfc8d5950cbcd5452e9895349158d585ff)
---
 pkgs/by-name/wi/windsurf/package.nix | 28 ++++++++++++++++++++++++++--
 1 file changed, 26 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/windsurf/package.nix b/pkgs/by-name/wi/windsurf/package.nix
index 6f5e6c97c769..80c61d715d04 100644
--- a/pkgs/by-name/wi/windsurf/package.nix
+++ b/pkgs/by-name/wi/windsurf/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   buildVscode,
+  fd,
   fetchurl,
   nixosTests,
   commandLineArgs ? "",
@@ -12,7 +13,7 @@ let
     (lib.importJSON ./info.json)."${stdenv.hostPlatform.system}"
       or (throw "windsurf: unsupported system ${stdenv.hostPlatform.system}");
 in
-buildVscode {
+(buildVscode {
   inherit commandLineArgs useVSCodeRipgrep;
 
   inherit (info) version vscodeVersion;
@@ -56,4 +57,27 @@ buildVscode {
     ];
     sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
   };
-}
+}).overrideAttrs
+  (oldAttrs: {
+    # Run patchelf manually *before* restoring the staticaly linked binaries
+    dontAutoPatchelf = stdenv.hostPlatform.isLinux;
+
+    runtimeDependencies =
+      (oldAttrs.runtimeDependencies or [ ])
+      ++ lib.optionals stdenv.hostPlatform.isLinux [
+        fd
+      ];
+
+    # devin-desktop ships statically-linked relocatable binaries;`patchelf --set-rpath` corrupts the self-relocation bootstrap,
+    # causing SIGSEGV. Since the autoPatchElfHook fires after postFixup, we need to disable it and patch before we replace the files.
+    postFixup =
+      (oldAttrs.postFixup or "")
+      + lib.optionalString stdenv.hostPlatform.isLinux ''
+        autoPatchelf -- "$out"
+        echo "Restoring static binaries"
+        cp ./resources/app/extensions/windsurf/devin/bin/devin "$out/lib/devin-desktop/resources/app/extensions/windsurf/devin/bin/devin"
+        cp ./resources/app/extensions/windsurf/bin/language_server_linux_x64 "$out/lib/devin-desktop/resources/app/extensions/windsurf/bin/language_server_linux_x64"
+
+        ln -sf "${lib.getExe fd}" "$out/lib/devin-desktop/resources/app/extensions/windsurf/bin/fd"
+      '';
+  })
