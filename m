From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] linuxPackages.rebuildImage: support embedding module certificates
Date: Wed, 07 Oct 2026 05:17:22 +0000
Message-ID: <571181.patch.8114d1c606b3@nixpkgs.nixlore.dev>
In-Reply-To: <571181@nixpkgs.nixlore.dev>
References: <571181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571181/commits/8114d1c606b32564bc3a3b3155fb0877ccf26cba
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/rebuild-image.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/rebuild-image.nix b/pkgs/os-specific/linux/kernel/rebuild-image.nix
index a96a38d0abe1..e5e867ee0bcc 100644
--- a/pkgs/os-specific/linux/kernel/rebuild-image.nix
+++ b/pkgs/os-specific/linux/kernel/rebuild-image.nix
@@ -5,6 +5,7 @@
 
 {
   target ? kernel.target,
+  modulesTree ? null,
 }:
 
 let
@@ -44,8 +45,20 @@ stdenv.mkDerivation {
 
   installTargets = [ (kernel.installTargetFor target) ];
 
+  moduleCertificates =
+    if modulesTree != null then
+      "${modulesTree}/lib/modules/${kernel.modDirVersion}/modules.cer"
+    else
+      null;
+
   dontConfigure = true;
 
+  preBuild = ''
+    if [[ -v moduleCertificates ]]; then
+      scripts/insert-sys-cert -b vmlinux -c "$moduleCertificates"
+    fi
+  '';
+
   env = kernel.env // {
     buildRoot = ".";
   };
