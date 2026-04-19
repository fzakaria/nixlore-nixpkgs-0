From: "Grant DeFayette" <grant@cavebatsofware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lmstudio: fix lms segfault on linux_x86_64
Date: Sun, 19 Apr 2026 19:36:47 +0000
Message-ID: <511533.patch.9098af30a9eb@nixpkgs.nixlore.dev>
In-Reply-To: <511533@nixpkgs.nixlore.dev>
References: <511533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511533/commits/9098af30a9eb1a435df5a3a091d3b13fdc265a66
X-GitHub-Login: cavebatsofware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As described in #510446 lms segfaults due to an unnecessary "--set-rpath" .

Removing that argument resolves the issue with lms.
---
 pkgs/by-name/lm/lmstudio/linux.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/lm/lmstudio/linux.nix b/pkgs/by-name/lm/lmstudio/linux.nix
index 054bb7b900c3..3ee92f83149c 100644
--- a/pkgs/by-name/lm/lmstudio/linux.nix
+++ b/pkgs/by-name/lm/lmstudio/linux.nix
@@ -51,9 +51,6 @@ appimageTools.wrapType2 {
     # lms cli tool
     install -m 755 ${appimageContents}/resources/app/.webpack/lms $out/bin/
 
-    patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" \
-    --set-rpath "${lib.getLib stdenv.cc.cc}/lib:${lib.getLib stdenv.cc.cc}/lib64:$out/lib:${
-      lib.makeLibraryPath [ (lib.getLib stdenv.cc.cc) ]
-    }" $out/bin/lms
+    patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" $out/bin/lms
   '';
 }
