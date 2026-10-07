From: "Cathal Mullan" <contact@cathal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stdenvAdapters.useWildLinker: make use of `-fuse-ld`
Date: Wed, 07 Oct 2026 20:33:48 +0000
Message-ID: <571490.patch.662e6a454947@nixpkgs.nixlore.dev>
In-Reply-To: <571490@nixpkgs.nixlore.dev>
References: <571490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571490/commits/662e6a454947650b7ea46631dd9480455e17a646
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/adapters.nix | 31 ++++++++++++++++++++++---------
 1 file changed, 22 insertions(+), 9 deletions(-)

diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index c8e12c7ede12..8ba82d608b24 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -363,16 +363,29 @@ rec {
     if !stdenv.targetPlatform.isLinux then
       throw "Wild only supports building Linux ELF files from Linux hosts."
     else
-      stdenv.override (prev: {
-        allowedRequisites = null;
-        cc = prev.cc.override {
-          bintools = prev.cc.bintools.override {
-            extraBuildCommands = ''
-              ln -fs ${pkgs.buildPackages.wild}/bin/* "$out/bin"
-            '';
+      stdenv.override (
+        prev:
+        {
+          allowedRequisites = null;
+          cc = prev.cc.override {
+            bintools = prev.cc.bintools.override {
+              extraBuildCommands = ''
+                ln -fs ${pkgs.buildPackages.wild}/bin/* "$out/bin"
+              '';
+            };
           };
-        };
-      });
+        }
+        //
+          lib.optionalAttrs
+            (stdenv.cc.isClang || (stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.version "16"))
+            {
+              mkDerivationFromStdenv = extendMkDerivationArgs prev (args: {
+                env = (args.env or { }) // {
+                  NIX_CFLAGS_LINK = toString (args.env.NIX_CFLAGS_LINK or "") + " -fuse-ld=wild";
+                };
+              });
+            }
+      );
 
   /*
     Modify a stdenv so that it builds binaries optimized specifically
