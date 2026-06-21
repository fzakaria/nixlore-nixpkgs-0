From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.bcachefs: fix vmlinux path
Date: Sun, 21 Jun 2026 12:57:33 +0000
Message-ID: <533907.patch.8811577314fb@nixpkgs.nixlore.dev>
In-Reply-To: <533907@nixpkgs.nixlore.dev>
References: <533907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533907/commits/8811577314fb3f95b8065b86ab2adeadf0d3691a
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From PR https://github.com/koverstreet/bcachefs-tools/pull/620

Also enable strictDeps.
---
 pkgs/by-name/bc/bcachefs-tools/kernel-module.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix b/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix
index 3660cf09f7d2..614410a039aa 100644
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
