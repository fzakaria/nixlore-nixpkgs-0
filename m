From: "Daniel Baker" <daniel.n.baker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] harfbuzz: add patch for CVE-2024-56732
Date: Wed, 16 Jul 2025 21:58:46 +0000
Message-ID: <425933.patch.6d3d9b081e02@nixpkgs.nixlore.dev>
In-Reply-To: <425933@nixpkgs.nixlore.dev>
References: <425933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425933/commits/6d3d9b081e02fd2ce3f1eba68233be588a037985
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CVE Details:
https://nvd.nist.gov/vuln/detail/CVE-2024-56732
https://github.com/harfbuzz/harfbuzz/security/advisories/GHSA-qmp9-xqm5-jh6m
---
 pkgs/development/libraries/harfbuzz/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/libraries/harfbuzz/default.nix b/pkgs/development/libraries/harfbuzz/default.nix
index d724e06433a4..e369b9cc1576 100644
--- a/pkgs/development/libraries/harfbuzz/default.nix
+++ b/pkgs/development/libraries/harfbuzz/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   pkg-config,
   glib,
   freetype,
@@ -43,6 +44,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-sssTvTUZBMuQOPkH3A3uCuBxJwYSQv41VrJ5XE6XSPw=";
   };
 
+  patches = [
+    (fetchpatch {
+      # CVE-2024-56732
+      url = "https://github.com/harfbuzz/harfbuzz/commit/1767f99e2e2196c3fcae27db6d8b60098d3f6d26.patch";
+      hash = "sha256-fsb0sHZrPx+CCuXqbMwwqsGUdSaHoMjet/2IKzsXyb4=";
+    })
+  ];
+
   postPatch =
     ''
       patchShebangs src/*.py test
