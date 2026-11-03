From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prometheus-alertmanager: various
Date: Tue, 03 Nov 2026 01:58:12 +0000
Message-ID: <582514.patch.9b01695e1de8@nixpkgs.nixlore.dev>
In-Reply-To: <582514@nixpkgs.nixlore.dev>
References: <582514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582514/commits/9b01695e1de8fbe10ba736400b48e9d481316432
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- use go from passthru for ldflags

- don't copy elmUi into go vendor, should fix the update bot failure

- use subpackage in updateScript
---
 pkgs/by-name/pr/prometheus-alertmanager/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-alertmanager/package.nix b/pkgs/by-name/pr/prometheus-alertmanager/package.nix
index d6d74bb4738d..d1aebd70dead 100644
--- a/pkgs/by-name/pr/prometheus-alertmanager/package.nix
+++ b/pkgs/by-name/pr/prometheus-alertmanager/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  go,
   buildGoModule,
   callPackage,
   fetchFromGitHub,
@@ -32,6 +31,10 @@ buildGoModule (finalAttrs: {
   postPatch = ''
     cp -r ${elmUi}/. ui/app/dist
   '';
+
+  # don't copy elmUi into go vendor
+  overrideModAttrs.postPatch = "";
+
   vendorHash = "sha256-YtFwsrlRVoMX4w7PoKpBbYq21lEOtzQt3jnLOdXk7VI=";
 
   subPackages = [
@@ -49,7 +52,7 @@ buildGoModule (finalAttrs: {
       "-X ${t}.Branch=unknown"
       "-X ${t}.BuildUser=nix@nixpkgs"
       "-X ${t}.BuildDate=unknown"
-      "-X ${t}.GoVersion=${lib.getVersion go}"
+      "-X ${t}.GoVersion=${lib.getVersion finalAttrs.passthru.go}"
     ];
 
   nativeBuildInputs = [ installShellFiles ];
@@ -84,8 +87,7 @@ buildGoModule (finalAttrs: {
         nixfmt elm-srcs.nix
         popd
 
-        nix-update prometheus-alertmanager --version "''${TAG#v}"
-        nix-update prometheus-alertmanager.elmUi
+        nix-update prometheus-alertmanager --version "''${TAG#v}" --subpackage elmUi
       '';
     });
   };
