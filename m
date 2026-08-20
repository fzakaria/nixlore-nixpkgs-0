From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devin-desktop: fix post-launch errors by using original wrapped binaries
Date: Thu, 20 Aug 2026 19:18:25 +0000
Message-ID: <554795.patch.e99424bfc8d5@nixpkgs.nixlore.dev>
In-Reply-To: <554795@nixpkgs.nixlore.dev>
References: <554795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554795/commits/e99424bfc8d5950cbcd5452e9895349158d585ff
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devin-desktop/package.nix | 28 +++++++++++++++++++++--
 1 file changed, 26 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/devin-desktop/package.nix b/pkgs/by-name/de/devin-desktop/package.nix
index d33b5d803dbf..debdffb8c53d 100644
--- a/pkgs/by-name/de/devin-desktop/package.nix
+++ b/pkgs/by-name/de/devin-desktop/package.nix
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
