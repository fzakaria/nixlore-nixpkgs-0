From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-check: fix version, vendorHash; use structuredAttrs
Date: Sun, 23 Aug 2026 00:09:49 +0000
Message-ID: <555555.patch.c396b05f9ce1@nixpkgs.nixlore.dev>
In-Reply-To: <555555@nixpkgs.nixlore.dev>
References: <555555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555555/commits/c396b05f9ce11e4e1645d28de04b0cf9506c04db
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-check/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/go/go-check/package.nix b/pkgs/by-name/go/go-check/package.nix
index 83c439954c95..6213a2e8b26d 100644
--- a/pkgs/by-name/go/go-check/package.nix
+++ b/pkgs/by-name/go/go-check/package.nix
@@ -4,19 +4,20 @@
   fetchFromGitLab,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "check";
-  version = "unstable-2018-12-24";
-  rev = "ccaba434e62accd51209476ad093810bd27ec150";
+  version = "0-unstable-2018-12-24";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitLab {
     owner = "opennota";
     repo = "check";
-    inherit rev;
+    rev = "ccaba434e62accd51209476ad093810bd27ec150";
     hash = "sha256-u8U/62LZEn1ffwdGsUCGam4HAk7b2LetomCLZzHuuas=";
   };
 
-  vendorHash = "sha256-DyysiVYFpncmyCzlHIOEtWlCMpm90AC3gdItI9WinSo=";
+  vendorHash = "sha256-XgYRw077ry+ZJSuelXH2imYjfTxW+i7nVZ3DurL5UPU=";
 
   meta = {
     description = "Set of utilities for checking Go sources";
