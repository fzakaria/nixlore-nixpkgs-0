From: "birkb" <birkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] samba: add `--version` tests for smbd, samba & samba-tool
Date: Mon, 01 Jun 2026 05:16:39 +0000
Message-ID: <526619.patch.6b7e4b04f3f5@nixpkgs.nixlore.dev>
In-Reply-To: <526619@nixpkgs.nixlore.dev>
References: <526619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526619/commits/6b7e4b04f3f5d228ae2ca6a081c0bd445d4a9c20
X-GitHub-Login: birkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: birkb <birkb@users.noreply.github.com>
---
 pkgs/servers/samba/4.x.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
index 77a6963eb748..0374d91e23ff 100644
--- a/pkgs/servers/samba/4.x.nix
+++ b/pkgs/servers/samba/4.x.nix
@@ -345,9 +345,20 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config = testers.hasPkgConfigModules {
       package = finalAttrs.finalPackage;
     };
-    version = testers.testVersion {
+    smbdVersion = testers.testVersion {
       command = "${finalAttrs.finalPackage}/bin/smbd -V";
       package = finalAttrs.finalPackage;
+      version = "Version ${finalAttrs.version}";
+    };
+    sambaVersion = testers.testVersion {
+      command = "${finalAttrs.finalPackage}/bin/samba --version";
+      package = finalAttrs.finalPackage;
+      version = "Version ${finalAttrs.version}";
+    };
+    sambatoolVersion = testers.testVersion {
+      command = "${finalAttrs.finalPackage}/bin/samba-tool --version";
+      package = finalAttrs.finalPackage;
+      version = finalAttrs.version;
     };
   };
 
