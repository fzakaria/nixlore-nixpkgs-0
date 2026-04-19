From: "Petr Portnov" <mrjarviscraft+nix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] static-web-server: 2.39.0 -> 2.42.0
Date: Sun, 19 Apr 2026 15:43:13 +0000
Message-ID: <511468.patch.15a67b2ce10f@nixpkgs.nixlore.dev>
In-Reply-To: <511468@nixpkgs.nixlore.dev>
References: <511468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511468/commits/15a67b2ce10f4f00f2f725e0cba903388ca9a0fa
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2ab659f08c513c20fa7929fb3edfc401c2b89569)
---
 pkgs/by-name/st/static-web-server/package.nix | 30 ++++++++++++-------
 1 file changed, 19 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/st/static-web-server/package.nix b/pkgs/by-name/st/static-web-server/package.nix
index a266759aa985..3ba23a31b64a 100644
--- a/pkgs/by-name/st/static-web-server/package.nix
+++ b/pkgs/by-name/st/static-web-server/package.nix
@@ -3,29 +3,31 @@
   rustPlatform,
   fetchFromGitHub,
   nixosTests,
+  versionCheckHook,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "static-web-server";
-  version = "2.39.0";
+  version = "2.42.0";
 
   src = fetchFromGitHub {
     owner = "static-web-server";
     repo = "static-web-server";
-    rev = "v${version}";
-    hash = "sha256-iprQlSHO+ac7v1odVoS/9IU+Zov8/xh1l9pm1PJE8fs=";
+    tag = "v${version}";
+    hash = "sha256-EWCkad2v937GPL7qeHxPp24wf3EWk+M5iQkZBhErv/Y=";
   };
 
-  cargoHash = "sha256-rNrGlgUvPezX7RnKhprRjl9DiJ/Crt4phmxnfY9tNXA=";
+  cargoHash = "sha256-RYTG54c4Q4uP4lAZpjfulP/BV4jDp5xxsa6vtSn+vOs=";
 
   # static-web-server already has special handling for files with modification
-  # time = unix epoch, but the nix store is unix epoch + 1 second.
+  # time = Unix epoch, but the nix store is Unix epoch + 1 second.
   patches = [ ./include-unix-time-plus-one.diff ];
 
-  # Some tests which implicitly relied on the above behavior now break.  Force
-  # an mtime update to fix.
+  # Some tests which implicitly relied on the above behavior now break.
+  # Force an mtime update to everything except symbolic inks to fix.
   postUnpack = ''
-    find . -exec touch -m {} +
+    find . -not -type l -exec touch -m {} +
   '';
 
   # Need to copy in the systemd units for systemd.packages to discover them
@@ -33,12 +35,18 @@ rustPlatform.buildRustPackage rec {
     install -Dm444 -t $out/lib/systemd/system/ systemd/static-web-server.{service,socket}
   '';
 
-  passthru.tests = {
-    inherit (nixosTests) static-web-server;
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      inherit (nixosTests) static-web-server;
+    };
   };
 
   meta = {
-    description = "Asynchronous web server for static files-serving";
+    description = "A cross-platform, high-performance and asynchronous web server for static files-serving";
     homepage = "https://static-web-server.net/";
     changelog = "https://github.com/static-web-server/static-web-server/blob/v${version}/CHANGELOG.md";
     license = with lib.licenses; [
