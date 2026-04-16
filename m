From: "Pascal Jungblut" <mail@pascalj.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] osm2pgsql: update fmt
Date: Thu, 16 Apr 2026 19:11:13 +0000
Message-ID: <510690.patch.398f3e3a6f5a@nixpkgs.nixlore.dev>
In-Reply-To: <510690@nixpkgs.nixlore.dev>
References: <510690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510690/commits/398f3e3a6f5a9aced8fc7a40957500d7d7bd59fb
X-GitHub-Login: pascalj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osm2pgsql/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/os/osm2pgsql/package.nix b/pkgs/by-name/os/osm2pgsql/package.nix
index 333037b46906..83a29c1eb440 100644
--- a/pkgs/by-name/os/osm2pgsql/package.nix
+++ b/pkgs/by-name/os/osm2pgsql/package.nix
@@ -2,9 +2,10 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   expat,
-  fmt_11,
+  fmt,
   proj,
   bzip2,
   cli11,
@@ -34,6 +35,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ZKSyMNc+EHY4QBTLtUiWiTMEcmAAbrV1xqxmvNF96f8=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/osm2pgsql-dev/osm2pgsql/commit/6c96199194807283d4b3acbc214ea5d679791d1f.patch";
+      name = "fix-fmt-localtime.patch";
+      hash = "sha256-9GRyrMEHYMwU82TJ55zef2Dbz1yO51jT4oryOtyJd9A=";
+    })
+  ];
+
   postPatch = ''
     # Remove bundled libraries
     rm -r contrib
@@ -46,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     bzip2
     cli11
     expat
-    fmt_11
+    fmt
     libosmium
     libpq
     nlohmann_json
