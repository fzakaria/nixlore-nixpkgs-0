From: "techknowlogick" <git@tklk.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kine: 0.14.5 -> 0.14.9
Date: Tue, 06 Jan 2026 15:50:37 +0000
Message-ID: <477478.patch.ef07b02dcaab@nixpkgs.nixlore.dev>
In-Reply-To: <477478@nixpkgs.nixlore.dev>
References: <477478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477478/commits/ef07b02dcaab03acb47e16a54dd2651132bff39e
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kine/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ki/kine/package.nix b/pkgs/by-name/ki/kine/package.nix
index 9245a65a6f5b..6f65e2216a39 100644
--- a/pkgs/by-name/ki/kine/package.nix
+++ b/pkgs/by-name/ki/kine/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "kine";
-  version = "0.14.5";
+  version = "0.14.9";
 
   src = fetchFromGitHub {
     owner = "k3s-io";
     repo = "kine";
     rev = "v${version}";
-    hash = "sha256-2I/igT7AjiPhLpK1pM5V2FvOF4Oc897HbsBMiwCnx/o=";
+    hash = "sha256-urstgYdmfWenpRIlvh0i91Ir97c6ZZo+G+YGyMHEfIE=";
   };
 
-  vendorHash = "sha256-Qx4yId072JhuXjF0Xd1/DnsnbsMlfuiwFqDKKw4rDLM=";
+  vendorHash = "sha256-JDduMpE5+EfIs+Q1zbqmk3hcoQFvxJSkCbFw7KZJsCk=";
 
   ldflags = [
     "-s"
@@ -28,6 +28,13 @@ buildGoModule rec {
     "CGO_CFLAGS" = "-DSQLITE_ENABLE_DBSTAT_VTAB=1 -DSQLITE_USE_ALLOCA=1";
   };
 
+  # TestBackend_List in the NATS driver is flaky due to race conditions in test
+  # Fixed with https://github.com/k3s-io/kine/commit/52aa8b86cc0b91dee2049202dacb21b136edcf24
+  # Remove skip after next Kine release
+  checkFlags = [
+    "-skip=^TestBackend_List$"
+  ];
+
   meta = {
     description = "etcdshim that translates etcd API to RDMS";
     homepage = "https://github.com/k3s-io/kine";
