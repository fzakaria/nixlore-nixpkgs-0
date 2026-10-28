From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kvmtool: fix device tree alignment on riscv32
Date: Wed, 28 Oct 2026 23:12:03 +0000
Message-ID: <580284.patch.920d52e8366d@nixpkgs.nixlore.dev>
In-Reply-To: <580284@nixpkgs.nixlore.dev>
References: <580284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580284/commits/920d52e8366daf8a12f24881c9dd119d6280abe9
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 pkgs/by-name/kv/kvmtool/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/kv/kvmtool/package.nix b/pkgs/by-name/kv/kvmtool/package.nix
index 147ea7b6425c..7d078ed238a6 100644
--- a/pkgs/by-name/kv/kvmtool/package.nix
+++ b/pkgs/by-name/kv/kvmtool/package.nix
@@ -1,6 +1,7 @@
 {
   stdenv,
   fetchgit,
+  fetchpatch,
   lib,
   dtc,
 }:
@@ -19,7 +20,15 @@ stdenv.mkDerivation {
     hash = "sha256-eVE3lM0Xsv11T9IQ694639rLqvjjaee1Ob60vq3Ho3g=";
   };
 
-  patches = [ ./strlcpy-glibc-2.38-fix.patch ];
+  patches = [
+    ./strlcpy-glibc-2.38-fix.patch
+    # Fixes FDT_ERR_ALIGNMENT on riscv32; drop once kvmtool has it
+    (fetchpatch {
+      name = "align-fdt-staging-buffer.patch";
+      url = "https://lore.kernel.org/kvm/20261028190531.48302-1-mikatammi@gmail.com/raw";
+      hash = "sha256-RO1Ael0mkxIMA4F2pGKkzhhMz3Bq9faL+VSII03S26Q=";
+    })
+  ];
 
   buildInputs = lib.optionals withLibfdt [ dtc ];
 
