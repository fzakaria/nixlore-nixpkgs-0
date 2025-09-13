From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mariadb-connector-c: fix build against gcc15
Date: Sat, 13 Sep 2025 14:18:26 +0000
Message-ID: <442634.patch.cc4495a889a6@nixpkgs.nixlore.dev>
In-Reply-To: <442634@nixpkgs.nixlore.dev>
References: <442634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442634/commits/cc4495a889a6e75d022a396f6458b64e8996ee4f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/mariadb/connector-c/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/servers/sql/mariadb/connector-c/default.nix b/pkgs/servers/sql/mariadb/connector-c/default.nix
index cf60c92808d6..f3ae54e43a5a 100644
--- a/pkgs/servers/sql/mariadb/connector-c/default.nix
+++ b/pkgs/servers/sql/mariadb/connector-c/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   curl,
   openssl,
@@ -28,6 +29,14 @@ stdenv.mkDerivation {
     inherit hash;
   };
 
+  patches = [
+    # fix compilation against gcc15
+    (fetchpatch {
+      url = "https://github.com/mariadb-corporation/mariadb-connector-c/commit/e8448137f3365568090d5c0d4051039ddc1cdb6f.patch";
+      hash = "sha256-aDbaaJA8DxGG5RrOa+CHhk4wuzlBy5tWyS+f/zVYU0c=";
+    })
+  ];
+
   outputs = [
     "out"
     "dev"
