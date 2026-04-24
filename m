From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinycbor: 0.6.1 -> 7.0
Date: Fri, 24 Apr 2026 04:13:42 +0000
Message-ID: <512983.patch.0be98faa2c54@nixpkgs.nixlore.dev>
In-Reply-To: <512983@nixpkgs.nixlore.dev>
References: <512983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512983/commits/0be98faa2c54211fa87e5bb13731d54ecc6b4581
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinycbor/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ti/tinycbor/package.nix b/pkgs/by-name/ti/tinycbor/package.nix
index 2d26f74e72bc..5982a0b1b7d8 100644
--- a/pkgs/by-name/ti/tinycbor/package.nix
+++ b/pkgs/by-name/ti/tinycbor/package.nix
@@ -1,4 +1,5 @@
 {
+  cmake,
   lib,
   stdenv,
   fetchFromGitHub,
@@ -6,22 +7,22 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tinycbor";
-  version = "0.6.1";
+  version = "7.0";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "tinycbor";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-JgkZAvZ63jjTdFRnyk+AeIWcGsg36UtPPFbhFjky9e8=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Fuw/hV3tVzoKf2Xrw64xuU+7xzSRPWL/ZdLjF0qICDY=";
   };
 
-  makeFlags = [ "prefix=$(out)" ];
+  nativeBuildInputs = [ cmake ];
 
   meta = {
     description = "Concise Binary Object Representation (CBOR) Library";
     mainProgram = "cbordump";
     homepage = "https://github.com/intel/tinycbor";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ tbutter ];
   };
 })
