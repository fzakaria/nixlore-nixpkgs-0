From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxPackages.openafs: Patch for Linux kernel 7.1
Date: Wed, 24 Jun 2026 10:33:18 +0000
Message-ID: <534892.patch.9f05bc573415@nixpkgs.nixlore.dev>
In-Reply-To: <534892@nixpkgs.nixlore.dev>
References: <534892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534892/commits/9f05bc5734159fe0310b544b8adb1088e9272e44
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
(cherry picked from commit 1008c97051459df1098806565922bf8012d63330)
---
 pkgs/by-name/op/openafs/module.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/op/openafs/module.nix b/pkgs/by-name/op/openafs/module.nix
index 234498b7b3dc..d9c455f5db41 100644
--- a/pkgs/by-name/op/openafs/module.nix
+++ b/pkgs/by-name/op/openafs/module.nix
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
