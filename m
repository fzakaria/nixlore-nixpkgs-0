From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.bcachefs: fix vmlinux path
Date: Sun, 21 Jun 2026 13:24:36 +0000
Message-ID: <533918.patch.8b1b0972b4e8@nixpkgs.nixlore.dev>
In-Reply-To: <533918@nixpkgs.nixlore.dev>
References: <533918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533918/commits/8b1b0972b4e8c887fa73e1ae773e7abed67ad3e3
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
