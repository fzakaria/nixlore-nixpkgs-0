From: "jaysa68" <git@jaysa.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] etcd_3_5: fix test with Go 1.27
Date: Sat, 14 Nov 2026 04:31:23 +0000
Message-ID: <587960.patch.b5e53101ad0e@nixpkgs.nixlore.dev>
In-Reply-To: <587960@nixpkgs.nixlore.dev>
References: <587960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587960/commits/b5e53101ad0ea74d81127cf869082d7b752a3578
X-GitHub-Login: jaysa68
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/etcd_3_5/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/et/etcd_3_5/package.nix b/pkgs/by-name/et/etcd_3_5/package.nix
index 549027e22f74..ca94b0f80a48 100644
--- a/pkgs/by-name/et/etcd_3_5/package.nix
+++ b/pkgs/by-name/et/etcd_3_5/package.nix
@@ -1,6 +1,7 @@
 {
   buildGoModule,
   fetchFromGitHub,
+  fetchpatch,
   lib,
   nixosTests,
   symlinkJoin,
@@ -48,6 +49,17 @@ let
 
     modRoot = "./server";
 
+    patches = [
+      (fetchpatch {
+        name = "go_1_27.patch";
+        url = "https://github.com/etcd-io/etcd/commit/b5b40fba5e69f6662fff673d1ffe5c2ce2e3b863.patch";
+        includes = [
+          "server/embed/config_test.go"
+        ];
+        hash = "sha256-mNboTMWuK9Y6/7bBXflOcxGIPnBjTqIctBKNXgKzSCU=";
+      })
+    ];
+
     preInstall = ''
       mv $GOPATH/bin/{server,etcd}
     '';
