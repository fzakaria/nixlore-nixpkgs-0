From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs: remove redundent configure flags
Date: Thu, 15 Oct 2026 12:32:25 +0000
Message-ID: <574436.patch.a0857e15ce94@nixpkgs.nixlore.dev>
In-Reply-To: <574436@nixpkgs.nixlore.dev>
References: <574436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574436/commits/a0857e15ce948dec0af4fd1303b7004a26c2a3bc
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/nodejs.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index d0d7b0f4e500..0cc9bc49c328 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -265,7 +265,10 @@ let
         # -dev outputs in the runtime closure. The cc wrapper already passes these
         # paths, so have pkgconf treat them as system paths and omit them.
         PKG_CONFIG_SYSTEM_INCLUDE_PATH = lib.makeSearchPathOutput "dev" "include" sharedLibInputs;
-        PKG_CONFIG_SYSTEM_LIBRARY_PATH = lib.makeSearchPathOutput "dev" "lib" sharedLibInputs;
+        PKG_CONFIG_SYSTEM_LIBRARY_PATH = lib.concatStringsSep ":" [
+          (lib.makeSearchPathOutput "dev" "lib" sharedLibInputs)
+          (lib.makeLibraryPath sharedLibInputs)
+        ];
       }
       // lib.optionalAttrs (!canExecute && !canEmulate) {
         # these are used in the --cross-compiling case. see comment at postConfigure.
@@ -330,10 +333,7 @@ let
       ++ lib.optional useSharedTemporal "--v8-enable-temporal-support"
       ++ lib.optionals (lib.versionOlder version "19") [ "--without-dtrace" ]
       ++ lib.optionals (lib.versionAtLeast version "22") [ "--use-prefix-to-find-headers" ]
-      ++ lib.concatMap (name: [
-        "--shared-${name}"
-        "--shared-${name}-libpath=${lib.getLib sharedLibDeps.${name}}/lib"
-      ]) (builtins.attrNames sharedLibDeps);
+      ++ map (name: "--shared-${name}") (builtins.attrNames sharedLibDeps);
 
       configurePlatforms = [ ];
 
