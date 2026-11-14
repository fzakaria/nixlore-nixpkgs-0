From: "jaysa68" <git@jaysa.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] etcd_3_6: fix test with Go 1.27
Date: Sat, 14 Nov 2026 04:31:24 +0000
Message-ID: <587960.patch.92f1114f1db6@nixpkgs.nixlore.dev>
In-Reply-To: <587960@nixpkgs.nixlore.dev>
References: <587960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587960/commits/92f1114f1db638e63592bbec5923369cdea579e6
X-GitHub-Login: jaysa68
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/etcd_3_6/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/et/etcd_3_6/package.nix b/pkgs/by-name/et/etcd_3_6/package.nix
index c3a946686a70..2518b0152f2f 100644
--- a/pkgs/by-name/et/etcd_3_6/package.nix
+++ b/pkgs/by-name/et/etcd_3_6/package.nix
@@ -1,6 +1,7 @@
 {
   buildGoModule,
   fetchFromGitHub,
+  fetchpatch,
   installShellFiles,
   lib,
   nixosTests,
@@ -51,6 +52,17 @@ let
 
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
