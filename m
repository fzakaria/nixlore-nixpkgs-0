From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/26] androidenv.androidPkgs.emulator: drop unused LLVM library
Date: Mon, 18 Aug 2025 05:48:24 +0000
Message-ID: <434642.patch.529489ffd31f@nixpkgs.nixlore.dev>
In-Reply-To: <434642@nixpkgs.nixlore.dev>
References: <434642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434642/commits/529489ffd31fe33c98d7acd46921d99991189d16
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

None of the libraries reference this.
---
 pkgs/development/mobile/androidenv/emulator.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/mobile/androidenv/emulator.nix b/pkgs/development/mobile/androidenv/emulator.nix
index afb7634e36f5..6fc9ae8c759a 100644
--- a/pkgs/development/mobile/androidenv/emulator.nix
+++ b/pkgs/development/mobile/androidenv/emulator.nix
@@ -36,7 +36,6 @@ deployAndroidPackage {
         nss
         nspr
         alsa-lib
-        llvmPackages_15.libllvm.lib
         waylandpp.lib
       ]
     )
@@ -70,10 +69,6 @@ deployAndroidPackage {
         patchelf --replace-needed libtiff.so.5 libtiff.so "$file" || true
       done
 
-      for file in $out/libexec/android-sdk/emulator/lib64/vulkan/libvulkan_lvp.so; do
-        patchelf --replace-needed libLLVM-15.so.1 libLLVM-15.so "$file" || true
-      done
-
       autoPatchelf $out
 
       # Wrap emulator so that it can load required libraries at runtime
