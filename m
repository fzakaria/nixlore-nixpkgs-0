From: "Redlonghead" <git@beardit.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] memos: fix update script
Date: Mon, 20 Oct 2025 03:04:22 +0000
Message-ID: <453692.patch.bb81a3859810@nixpkgs.nixlore.dev>
In-Reply-To: <453692@nixpkgs.nixlore.dev>
References: <453692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453692/commits/bb81a3859810ad39379fabf650cd5fd6672f0cec
X-GitHub-Login: Redlonghead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/memos/package.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/me/memos/package.nix b/pkgs/by-name/me/memos/package.nix
index dfd9ea5bce99..b1beb4d28790 100644
--- a/pkgs/by-name/me/memos/package.nix
+++ b/pkgs/by-name/me/memos/package.nix
@@ -24,6 +24,7 @@ let
 
   memos-protobuf-gen = stdenvNoCC.mkDerivation {
     name = "memos-protobuf-gen";
+    pname = "memos-protobuf-gen";
     inherit src;
 
     nativeBuildInputs = [
@@ -101,13 +102,16 @@ buildGoModule {
     cp -r {${memos-protobuf-gen},.}/proto/gen
   '';
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--subpackage"
-      "memos-web"
-      "--subpackage"
-      "memos-protobuf-gen"
-    ];
+  passthru = {
+    inherit memos-web memos-protobuf-gen;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "memos-web"
+        "--subpackage"
+        "memos-protobuf-gen"
+      ];
+    };
   };
 
   meta = {
