From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/27] blightmud: prepare for structuredAttrs
Date: Fri, 19 Dec 2025 15:54:36 +0000
Message-ID: <472429.patch.e95d301e3d8b@nixpkgs.nixlore.dev>
In-Reply-To: <472429@nixpkgs.nixlore.dev>
References: <472429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472429/commits/e95d301e3d8b89b2bf73b7fd44af93510b22d3d0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blightmud/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/bl/blightmud/package.nix b/pkgs/by-name/bl/blightmud/package.nix
index aa9341e472c3..a07ceb831dc5 100644
--- a/pkgs/by-name/bl/blightmud/package.nix
+++ b/pkgs/by-name/bl/blightmud/package.nix
@@ -55,9 +55,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
         "test_tls_init_no_verify"
         "test_tls_init_verify"
       ];
-      skipFlag = test: "--skip " + test;
     in
-    builtins.concatStringsSep " " (map skipFlag skipList);
+    builtins.map (x: "--skip=" + x) skipList;
 
   meta = {
     description = "Terminal MUD client written in Rust";
