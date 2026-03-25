From: "Giorgio Gallo" <giorgio.gallo@bitnic.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pup: unstable-2022-03-06 -> 0.4.2
Date: Wed, 25 Mar 2026 17:33:08 +0000
Message-ID: <503445.patch.ced7c0c2b958@nixpkgs.nixlore.dev>
In-Reply-To: <503445@nixpkgs.nixlore.dev>
References: <503445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503445/commits/ced7c0c2b958dd9066c56b281be7b7789fbc4535
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pup/package.nix | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/pu/pup/package.nix b/pkgs/by-name/pu/pup/package.nix
index bd9868d7178d..2bafd12696b2 100644
--- a/pkgs/by-name/pu/pup/package.nix
+++ b/pkgs/by-name/pu/pup/package.nix
@@ -4,24 +4,25 @@
   fetchFromGitHub,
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
 
   meta = {
-    description = "Parsing HTML at the command line";
+    description = "CLI HTML parser";
     mainProgram = "pup";
-    homepage = "https://github.com/ericchiang/pup";
+    homepage = "https://github.com/gromgit/pup";
+    changelog = "https://github.com/gromgit/pup/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.giorgiga ];
   };
-}
+})
