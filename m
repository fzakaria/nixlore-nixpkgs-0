From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libselinux: add updateScript
Date: Tue, 22 Sep 2026 11:57:14 +0000
Message-ID: <565823.patch.98df411e416b@nixpkgs.nixlore.dev>
In-Reply-To: <565823@nixpkgs.nixlore.dev>
References: <565823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565823/commits/98df411e416b2965d46c7abdbb7d72998dd7219e
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libselinux/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/li/libselinux/package.nix b/pkgs/by-name/li/libselinux/package.nix
index 7f0b23d328c7..3a652d210862 100644
--- a/pkgs/by-name/li/libselinux/package.nix
+++ b/pkgs/by-name/li/libselinux/package.nix
@@ -10,6 +10,7 @@
   python3 ? null,
   python3Packages ? null,
   fts,
+  nix-update-script,
 }:
 
 assert enablePython -> swig != null && python3 != null && !stdenv.hostPlatform.isStatic;
@@ -116,6 +117,13 @@ stdenv.mkDerivation (finalAttrs: {
     popd
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^([0-9\\.]+)$"
+    ];
+  };
+
   meta = removeAttrs libsepol.meta [ "outputsToInstall" ] // {
     description = "SELinux core library";
   };
