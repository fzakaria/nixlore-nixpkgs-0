From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vmware-workstation: download bundle from archive.org
Date: Tue, 29 Jul 2025 20:32:24 +0000
Message-ID: <429455.patch.e095d18b9f34@nixpkgs.nixlore.dev>
In-Reply-To: <429455@nixpkgs.nixlore.dev>
References: <429455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429455/commits/e095d18b9f34ceb2f79cc6ce04b65a18ebcddb1b
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vm/vmware-workstation/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/vm/vmware-workstation/package.nix b/pkgs/by-name/vm/vmware-workstation/package.nix
index 702c060e115e..d21eb8b0f67e 100644
--- a/pkgs/by-name/vm/vmware-workstation/package.nix
+++ b/pkgs/by-name/vm/vmware-workstation/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   buildFHSEnv,
-  requireFile,
+  fetchurl,
   lib,
   zlib,
   gdbm,
@@ -38,9 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "17.6.4";
   build = "24832109";
 
-  src = requireFile {
-    name = "VMware-Workstation-Full-${finalAttrs.version}-${finalAttrs.build}.x86_64.bundle";
-    url = "https://support.broadcom.com/group/ecx/productdownloads?subfamily=VMware%20Workstation%20Pro&freeDownloads=true";
+  src = fetchurl {
+    url = "https://archive.org/download/vmware-workstation-full-${finalAttrs.version}-${finalAttrs.build}.x86_64/VMware-Workstation-Full-${finalAttrs.version}-${finalAttrs.build}.x86_64.bundle";
     hash = "sha256-ZPv7rqzEiGVGgRQ2Kiu6rekRDMnoe8O9k4OWun8Zqb0=";
   };
 
