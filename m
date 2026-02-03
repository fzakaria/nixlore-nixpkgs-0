From: "Manuel Mendez" <git@i.m.mmlb.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcat: Add updateScript, convert to finalAttrs, drop with lib.maintainers
Date: Tue, 03 Feb 2026 17:30:20 +0000
Message-ID: <486617.patch.23731c854b7f@nixpkgs.nixlore.dev>
In-Reply-To: <486617@nixpkgs.nixlore.dev>
References: <486617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486617/commits/23731c854b7ff8669be49aa84c90b52ef77fe59c
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tc/tcat/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tc/tcat/package.nix b/pkgs/by-name/tc/tcat/package.nix
index efc28577f938..cc47e43dba3e 100644
--- a/pkgs/by-name/tc/tcat/package.nix
+++ b/pkgs/by-name/tc/tcat/package.nix
@@ -2,25 +2,30 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "tcat";
   version = "1.0.0";
   src = fetchFromGitHub {
     owner = "rsc";
     repo = "tcat";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     sha256 = "1szzfz5xsx9l8gjikfncgp86hydzpvsi0y5zvikd621xkp7g7l21";
   };
   vendorHash = null;
   subPackages = ".";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Table cat";
     homepage = "https://github.com/rsc/tcat";
-    maintainers = with lib.maintainers; [ mmlb ];
+    maintainers = [
+      lib.maintainers.mmlb
+    ];
     license = lib.licenses.bsd3;
     mainProgram = "tcat";
   };
-}
+})
