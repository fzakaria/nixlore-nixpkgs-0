From: "Jan Christoph Ebersbach" <jan-christoph.ebersbach@identinet.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sope: 5.12.3 -> 5.12.7
Date: Sun, 17 May 2026 08:44:10 +0000
Message-ID: <521195.patch.1f66e2259f5c@nixpkgs.nixlore.dev>
In-Reply-To: <521195@nixpkgs.nixlore.dev>
References: <521195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521195/commits/1f66e2259f5cc0f349ccc49fc97d6552108426dc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b2a060703489a024bcec5855550ae4107b6267c3)
---
 pkgs/by-name/so/sope/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/so/sope/package.nix b/pkgs/by-name/so/sope/package.nix
index 98824e29040d..06f8c9fd1134 100644
--- a/pkgs/by-name/so/sope/package.nix
+++ b/pkgs/by-name/so/sope/package.nix
@@ -2,7 +2,6 @@
   lib,
   clangStdenv,
   fetchFromGitHub,
-  fetchpatch,
   libxml2,
   openssl,
   openldap,
@@ -15,23 +14,15 @@
 
 clangStdenv.mkDerivation rec {
   pname = "sope";
-  version = "5.12.3";
+  version = "5.12.7";
 
   src = fetchFromGitHub {
     owner = "Alinto";
     repo = "sope";
     rev = "SOPE-${version}";
-    hash = "sha256-GeJ1o8Juw7jm3/pkfuMqVpfMxKewU6hQmBoPmb0HgTc=";
+    hash = "sha256-0G28qDXygDe/TJ2znNE+NVQry3bkqUO59jqtJm/t2S4=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "CVE-2025-53603.patch";
-      url = "https://github.com/Alinto/sope/commit/e954ab0cd254dc1837af690329b04504410cbe63.patch";
-      hash = "sha256-F/dexphHH8S90njmTDvm+NZChbKekv78tUgB+VFOsSY=";
-    })
-  ];
-
   nativeBuildInputs = lib.optional (libpq != null) [ libpq.pg_config ];
   buildInputs = [
     gnustep-base
