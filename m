From: "lukts30" <llukas21307@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] virt-v2v: add updateScript
Date: Tue, 05 Aug 2025 17:26:52 +0000
Message-ID: <431230.patch.aa0a17e8557f@nixpkgs.nixlore.dev>
In-Reply-To: <431230@nixpkgs.nixlore.dev>
References: <431230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431230/commits/aa0a17e8557f78d87f704c35dbc93fbe7b400231
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/virt-v2v/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/vi/virt-v2v/package.nix b/pkgs/by-name/vi/virt-v2v/package.nix
index e482a250897f..e20eba572589 100644
--- a/pkgs/by-name/vi/virt-v2v/package.nix
+++ b/pkgs/by-name/vi/virt-v2v/package.nix
@@ -24,6 +24,7 @@
   withWindowsGuestSupport ? true,
   pkgsCross, # for rsrvany
   virtio-win,
+  gitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -94,6 +95,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
 
+  passthru.updateScript = gitUpdater {
+    url = "https://github.com/libguestfs/guestfs-tools";
+    rev-prefix = "v";
+    odd-unstable = true;
+  };
+
   meta = {
     homepage = "https://github.com/libguestfs/virt-v2v";
     description = "Convert guests from foreign hypervisors to run on KVM";
