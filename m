From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lix: add logDir to derivation input parameters
Date: Fri, 01 May 2026 11:11:28 +0000
Message-ID: <515380.patch.9ff586ee72db@nixpkgs.nixlore.dev>
In-Reply-To: <515380@nixpkgs.nixlore.dev>
References: <515380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515380/commits/9ff586ee72db8d335c0d54002a593c271a934e90
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/lix/common-lix.nix | 2 ++
 pkgs/tools/package-management/lix/default.nix    | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/tools/package-management/lix/common-lix.nix b/pkgs/tools/package-management/lix/common-lix.nix
index 9e400afd6b06..06644e49d6c6 100644
--- a/pkgs/tools/package-management/lix/common-lix.nix
+++ b/pkgs/tools/package-management/lix/common-lix.nix
@@ -103,6 +103,7 @@ assert lib.assertMsg (
 
   confDir,
   stateDir,
+  logDir,
   storeDir,
 }:
 let
@@ -346,6 +347,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     (lib.mesonOption "store-dir" storeDir)
     (lib.mesonOption "state-dir" stateDir)
+    (lib.mesonOption "log-dir" logDir)
     (lib.mesonOption "sysconfdir" confDir)
   ]
   ++ lib.optionals hasDtraceSupport [
diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index dc16f7ab3cd4..33cb2aed9f39 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -32,6 +32,7 @@
 
   storeDir ? "/nix/store",
   stateDir ? "/nix/var",
+  logDir ? "/nix/var/log/nix",
   confDir ? "/etc",
 }:
 let
@@ -72,6 +73,7 @@ let
           inherit
             storeDir
             stateDir
+            logDir
             confDir
             ;
 
