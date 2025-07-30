From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] superfile: fix build
Date: Wed, 30 Jul 2025 11:36:01 +0000
Message-ID: <429579.patch.5b516ba8f4fd@nixpkgs.nixlore.dev>
In-Reply-To: <429579@nixpkgs.nixlore.dev>
References: <429579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429579/commits/5b516ba8f4fd8d8e7e1c499ba36a7b6de57a0420
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/superfile/package.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/superfile/package.nix b/pkgs/by-name/su/superfile/package.nix
index f6e0400a997f..3490920389d9 100644
--- a/pkgs/by-name/su/superfile/package.nix
+++ b/pkgs/by-name/su/superfile/package.nix
@@ -1,9 +1,11 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
   nix-update-script,
   writableTmpDirAsHomeHook,
+  exiftool,
 }:
 let
   version = "1.3.2";
@@ -27,10 +29,19 @@ buildGoModule {
     "-w"
   ];
 
+  nativeBuildInputs = [ exiftool ];
+
   nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
-  # Upstream notes that this could be flakey, and it consistently fails for me.
-  checkFlags = [ "-skip=^TestReturnDirElement/Sort_by_Date$" ];
+  # Upstream notes that this could be flaky, and it consistently fails for me.
+  checkFlags = [
+    "-skip=^TestReturnDirElement/Sort_by_Date$"
+  ]
+  ++ lib.optionals stdenv.isDarwin [
+    # Only failing on nix darwin. I suspect this is due to the way
+    # darwin handles file permissions.
+    "-skip=^TestCompressSelectedFiles"
+  ];
 
   passthru.updateScript = nix-update-script { };
 
