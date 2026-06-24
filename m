From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxPackages.openafs: Patch for Linux kernel 7.1
Date: Wed, 24 Jun 2026 10:32:38 +0000
Message-ID: <534891.patch.08efb46ea64c@nixpkgs.nixlore.dev>
In-Reply-To: <534891@nixpkgs.nixlore.dev>
References: <534891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534891/commits/08efb46ea64c48d27c415bfce6d685ecd5c6522c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
(cherry picked from commit 1008c97051459df1098806565922bf8012d63330)
---
 pkgs/servers/openafs/1.8/module.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/servers/openafs/1.8/module.nix b/pkgs/servers/openafs/1.8/module.nix
index 6c11c8331a3e..07aa572993c8 100644
--- a/pkgs/servers/openafs/1.8/module.nix
+++ b/pkgs/servers/openafs/1.8/module.nix
@@ -28,6 +28,16 @@ stdenv.mkDerivation {
   inherit src;
 
   patches = [
+    # Linux: pagevec.h renamed to folio_batch.h
+    (fetchpatch {
+      url = "https://github.com/openafs/openafs/commit/d47c438aec49e417066a7bef00bd82078014f5ea.patch";
+      hash = "sha256-LPURZovpl6KbigzP4mNjgHvPlXYKY5Pxh8sj9RT2W08=";
+    })
+    # Linux: Add comment for d_alias configure test
+    (fetchpatch {
+      url = "https://github.com/openafs/openafs/commit/fd157926f08d10afe981d85654395bbf083ea7a3.patch";
+      hash = "sha256-gJ+ylIEZwJcpTWc5hmIXS/QcxtICqjaEzZsl2QegjhY=";
+    })
   ];
 
   nativeBuildInputs = [
