From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] cassandra-cpp-driver: fix build with cmake4
Date: Mon, 05 Jan 2026 20:59:20 +0000
Message-ID: <477278.patch.9734bedf0da5@nixpkgs.nixlore.dev>
In-Reply-To: <477278@nixpkgs.nixlore.dev>
References: <477278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477278/commits/9734bedf0da5908af986e3ce9c418cec6161adaa
X-GitHub-Login: c3lphie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply patch from https://github.com/apache/cassandra-cpp-driver/pull/580

(cherry picked from commit ae22b089e5822c6d6c9c385148cea2be76e85f22)
---
 .../libraries/cassandra-cpp-driver/default.nix         | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/libraries/cassandra-cpp-driver/default.nix b/pkgs/development/libraries/cassandra-cpp-driver/default.nix
index 59b52ecfa25c..66e868fe9692 100644
--- a/pkgs/development/libraries/cassandra-cpp-driver/default.nix
+++ b/pkgs/development/libraries/cassandra-cpp-driver/default.nix
@@ -1,5 +1,6 @@
 {
   fetchFromGitHub,
+  fetchpatch,
   lib,
   stdenv,
   cmake,
@@ -20,6 +21,15 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-GuvmKHJknudyn7ahrn/8+kKUA4NW5UjCfkYoX3aTE+Q=";
   };
 
+  patches = [
+    # https://github.com/apache/cassandra-cpp-driver/pull/580
+    (fetchpatch {
+      name = "fix-cmake-version.patch";
+      url = "https://github.com/apache/cassandra-cpp-driver/commit/a4061051bcdfa0a67117b546897552c38493d545.patch?full_index=1";
+      hash = "sha256-hQhm2SYLd8uPC85/iOH3sEM2KvoIGwV+9NGIJFnZJhc=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
