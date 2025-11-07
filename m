From: "Redlonghead" <git@beardit.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coreshot: fix building with qt 6.10
Date: Fri, 07 Nov 2025 04:33:12 +0000
Message-ID: <459359.patch.de8c403f2810@nixpkgs.nixlore.dev>
In-Reply-To: <459359@nixpkgs.nixlore.dev>
References: <459359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459359/commits/de8c403f28104228aa8e67d5cc7f59b9dedaa65c
X-GitHub-Login: Redlonghead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/cubocore-packages/coreshot/default.nix          | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/misc/cubocore-packages/coreshot/default.nix b/pkgs/applications/misc/cubocore-packages/coreshot/default.nix
index 4531a57317ec..50a38084194e 100644
--- a/pkgs/applications/misc/cubocore-packages/coreshot/default.nix
+++ b/pkgs/applications/misc/cubocore-packages/coreshot/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
+  fetchpatch,
   qt6,
   cmake,
   ninja,
@@ -20,6 +21,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-5KGaMCL9BCGZwK7HQz87B1qrNvx5SQyMooZw4MwMdCc=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "fix-building-with-Qt-610";
+      url = "https://gitlab.com/cubocore/coreapps/coreshot/-/commit/a01c943bec46eea261f545957dbafafc3ea370bb.patch";
+      hash = "sha256-SD4bYM8nBnGPO8iS8htFZZFUdimbLmpqxgWPioLMjsM=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     ninja
