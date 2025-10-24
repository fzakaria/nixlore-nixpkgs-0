From: "Kylie McClain" <kylie@somas.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kdePackages.libquotient: add upstream patch to fix library consumers
Date: Fri, 24 Oct 2025 00:43:09 +0000
Message-ID: <455083.patch.9b6d78b4d933@nixpkgs.nixlore.dev>
In-Reply-To: <455083@nixpkgs.nixlore.dev>
References: <455083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455083/commits/9b6d78b4d933aed3785362dccc0bb3440b779d00
X-GitHub-Login: somasis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NeoChat currently fails to build fails without this.
<https://github.com/quotient-im/libQuotient/pull/932>
---
 pkgs/development/libraries/libquotient/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/libraries/libquotient/default.nix b/pkgs/development/libraries/libquotient/default.nix
index 2eb566d7f638..1a2dcda40d50 100644
--- a/pkgs/development/libraries/libquotient/default.nix
+++ b/pkgs/development/libraries/libquotient/default.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   olm,
   openssl,
@@ -26,6 +27,17 @@ stdenv.mkDerivation rec {
     hash = "sha256-wdIE5LI4l3WUvpGfoJBL8sjBl2k8NfZTh9CjfJc9FIA=";
   };
 
+  patches = [
+    # Fix use of libquotient by library consumers like NeoChat;
+    # without this (upstreamed) patch, consumers will fail to
+    # build when trying to link to Qt6::CorePrivate.
+    # Remove when bumping package version.
+    (fetchpatch {
+      url = "https://github.com/quotient-im/libQuotient/commit/6d5a80ddaab5803c318240c7978a16fbdc36bb34.patch";
+      hash = "sha256-JMdcywGgZ0Gev/Nce4oPiMJQxTBJYPoq+WoT3WLWWNQ=";
+    })
+  ];
+
   nativeBuildInputs = [ cmake ];
 
   propagatedBuildInputs = [
