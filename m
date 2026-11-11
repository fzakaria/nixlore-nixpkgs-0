From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oidc-agent: fix build by adding missing import
Date: Wed, 11 Nov 2026 12:00:55 +0000
Message-ID: <586688.patch.1638b6013995@nixpkgs.nixlore.dev>
In-Reply-To: <586688@nixpkgs.nixlore.dev>
References: <586688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586688/commits/1638b6013995d950bad9271aca15803c2a654a31
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v2 fetches patch from upstream PR
---
 pkgs/by-name/oi/oidc-agent/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/oi/oidc-agent/package.nix b/pkgs/by-name/oi/oidc-agent/package.nix
index 2f721f059b71..26966192c241 100644
--- a/pkgs/by-name/oi/oidc-agent/package.nix
+++ b/pkgs/by-name/oi/oidc-agent/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   curl,
   webkitgtk_4_1,
   libmicrohttpd,
@@ -24,6 +25,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-n88PQgFqsYiFwngaz1LGicVszoiepafshZa5/DiNw3I=";
   };
 
+  patches = [
+    # Proposed to upstream https://github.com/indigo-dc/oidc-agent/pull/671
+    (fetchpatch {
+      name = "crypt-stdio.patch";
+      url = "https://github.com/indigo-dc/oidc-agent/commit/50c0c44815f0ca0076148de6f0034e4dc5ba4f5c.patch?full_index=1";
+      hash = "sha256-R7w+SvoVDD/OiGlhQxAiV5BUaEAxEUCGg6pE/0kzHhk=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
     help2man
