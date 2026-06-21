From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.bcachefs: fix vmlinux path
Date: Sun, 21 Jun 2026 13:24:10 +0000
Message-ID: <533917.patch.7853eaf404d9@nixpkgs.nixlore.dev>
In-Reply-To: <533917@nixpkgs.nixlore.dev>
References: <533917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533917/commits/7853eaf404d9347ac09401d85899012a06bd18be
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From PR https://github.com/koverstreet/bcachefs-tools/pull/620

Also enable strictDeps.

(cherry picked from commit 8811577314fb3f95b8065b86ab2adeadf0d3691a)
---
 pkgs/by-name/bc/bcachefs-tools/kernel-module.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix b/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix
index ad9e4a9c5483..5516097c33e8 100644
--- a/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix
+++ b/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix
@@ -11,9 +11,15 @@ stdenv.mkDerivation {
   version = "${kernel.version}-${bcachefs-tools.version}";
 
   __structuredAttrs = true;
+  strictDeps = true;
 
   src = bcachefs-tools.dkms;
 
+  postPatch = ''
+    substituteInPlace src/fs/bcachefs/Makefile \
+      --replace-fail '$(objtree)/vmlinux' '${kernel.dev}/vmlinux'
+  '';
+
   nativeBuildInputs = kernel.moduleBuildDependencies;
 
   enableParallelBuilding = true;
