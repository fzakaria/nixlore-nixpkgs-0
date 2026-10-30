From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] lidarr: add package_info
Date: Fri, 30 Oct 2026 16:12:20 +0000
Message-ID: <581035.patch.c17c54effb21@nixpkgs.nixlore.dev>
In-Reply-To: <581035@nixpkgs.nixlore.dev>
References: <581035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581035/commits/c17c54effb21c0beb69c3f8b50daaad62d86f444
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lidarr/package.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/lidarr/package.nix b/pkgs/by-name/li/lidarr/package.nix
index 4b477f354eec..945811fe5c66 100644
--- a/pkgs/by-name/li/lidarr/package.nix
+++ b/pkgs/by-name/li/lidarr/package.nix
@@ -11,6 +11,7 @@
   nodejs-slim_24,
   nixosTests,
   nix-update-script,
+  writeText,
 }:
 let
   rid = dotnetCorePackages.systemToDotnetRid stdenvNoCC.hostPlatform.system;
@@ -32,8 +33,11 @@ buildDotnetModule (finalAttrs: {
 
   strictDeps = true;
 
+  installPath = "${placeholder "out"}/lib/lidarr/bin";
+
   postInstall = ''
-    cp -a -- ${finalAttrs.passthru.frontend} "$out"/lib/lidarr/UI
+    cp -a -- ${finalAttrs.passthru.frontend} "$dotnetInstallPath"/UI
+    cp -- ${finalAttrs.passthru.package_info} "$dotnetInstallPath"/../package_info
   '';
 
   nugetDeps = ./deps.json;
@@ -140,6 +144,15 @@ buildDotnetModule (finalAttrs: {
       '';
     };
 
+    package_info = writeText "${finalAttrs.pname}-package_info" (
+      lib.generators.toKeyValue { } {
+        PackageAuthor = "[NixOS](https://nixos.org)";
+        PackageVersion = finalAttrs.version;
+        UpdateMethod = "External";
+        UpdateMethodMessage = "Lidarr is managed by Nix. Update it through your system configuration.";
+      }
+    );
+
     tests = { inherit (nixosTests) lidarr; };
 
     updateScript = nix-update-script {
