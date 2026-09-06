From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] protobuf: add `meta.pkgConfigModules`
Date: Sun, 06 Sep 2026 17:14:48 +0000
Message-ID: <560607.patch.dc3cf5062f4c@nixpkgs.nixlore.dev>
In-Reply-To: <560607@nixpkgs.nixlore.dev>
References: <560607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560607/commits/dc3cf5062f4c8449a7921a380fa87d7cde3ac8d8
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/protobuf/generic.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/libraries/protobuf/generic.nix b/pkgs/development/libraries/protobuf/generic.nix
index 08c2ac50cad5..958ef2b7d19d 100644
--- a/pkgs/development/libraries/protobuf/generic.nix
+++ b/pkgs/development/libraries/protobuf/generic.nix
@@ -186,6 +186,10 @@ stdenv.mkDerivation (finalAttrs: {
       inherit (python3.pkgs) celery;
 
       version = testers.testVersion { package = protobuf; };
+
+      pkg-config = testers.hasPkgConfigModules {
+        package = protobuf;
+      };
     };
 
     inherit abseil-cpp;
@@ -203,5 +207,15 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://protobuf.dev/";
     maintainers = with lib.maintainers; [ GaetanLepage ];
     mainProgram = "protoc";
+    pkgConfigModules = [
+      "protobuf"
+      "protobuf_lite"
+    ]
+    ++ lib.optionals (lib.versionAtLeast version "22") [
+      "utf8_range"
+    ]
+    ++ lib.optionals (lib.versionAtLeast version "27") [
+      "upb"
+    ];
   };
 })
