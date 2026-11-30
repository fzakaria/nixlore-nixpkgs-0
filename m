From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildGoModule: enable BIND_NOW where available
Date: Mon, 30 Nov 2026 00:21:50 +0000
Message-ID: <595312.patch.517a4185384f@nixpkgs.nixlore.dev>
In-Reply-To: <595312@nixpkgs.nixlore.dev>
References: <595312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595312/commits/517a4185384f2d9de89de34b96d3aa19fbace4d7
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BIND_NOW enables full RELRO support, which provides additional
GOT-overwrite protection.
---
 pkgs/build-support/go/module.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index 92f0f81adc0a..37762bda2148 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -247,8 +247,12 @@ lib.extendMkDerivation {
 
       inherit enableParallelBuilding;
 
-      # If not set to an explicit value, set the buildid empty for reproducibility.
-      ldflags = ldflags ++ lib.optional (!lib.any (lib.hasPrefix "-buildid=") ldflags) "-buildid=";
+      ldflags =
+        ldflags
+        # If not set to an explicit value, set the buildid empty for reproducibility.
+        ++ lib.optional (!lib.any (lib.hasPrefix "-buildid=") ldflags) "-buildid="
+        # Enables full RELRO: "mark a dynamically linked ELF object for immediate function binding"
+        ++ lib.optional (!stdenv.hostPlatform.isStatic && stdenv.hostPlatform.isElf) "-bindnow";
 
       configurePhase =
         args.configurePhase or (
