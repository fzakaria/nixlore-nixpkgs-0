From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pup: unstable-2022-03-06 -> 0.4.2; add ulysseszhan as maintainer
Date: Fri, 27 Mar 2026 21:14:13 +0000
Message-ID: <504227.patch.02c451032094@nixpkgs.nixlore.dev>
In-Reply-To: <504227@nixpkgs.nixlore.dev>
References: <504227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504227/commits/02c451032094bc6c514be1c39e76ce864e6acb2b
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pup/package.nix | 23 +++++++++++++----------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/pu/pup/package.nix b/pkgs/by-name/pu/pup/package.nix
index bd9868d7178d..257b11d8444a 100644
--- a/pkgs/by-name/pu/pup/package.nix
+++ b/pkgs/by-name/pu/pup/package.nix
@@ -2,26 +2,29 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
-buildGoModule {
+buildGoModule (finalAttrs: {
   pname = "pup";
-  version = "unstable-2022-03-06";
+  version = "0.4.2";
 
   src = fetchFromGitHub {
-    owner = "ericchiang";
+    owner = "gromgit";
     repo = "pup";
-    rev = "5a57cf111366c7c08999a34b2afd7ba36d58a96d";
-    hash = "sha256-Ledg3xPbu71L5qUY033bru/lw03jws3s4YlAarIuqaA=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-FnMPrgALABCQ9WKYEqEvB7guKHyYaXa3nU4jxZILzYw=";
   };
 
-  vendorHash = "sha256-/MDSWIuSYNxKbTslqIooI2qKA8Pye0yJF2dY8g8qbWI=";
+  vendorHash = "sha256-VoCot34BhtrY0bjgm1z6LBbtsiBdw7fjLqVB3/hxTlM=";
+
+  updateScript = nix-update-script { };
 
   meta = {
-    description = "Parsing HTML at the command line";
+    description = "Parsing HTML at the command line (gromgit fork)";
     mainProgram = "pup";
-    homepage = "https://github.com/ericchiang/pup";
+    homepage = "https://github.com/gromgit/pup";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ ulysseszhan ];
   };
-}
+})
