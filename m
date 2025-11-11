From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpq: 18.0 -> 18.1
Date: Tue, 11 Nov 2025 12:00:43 +0000
Message-ID: <460645.patch.a52728a9b15e@nixpkgs.nixlore.dev>
In-Reply-To: <460645@nixpkgs.nixlore.dev>
References: <460645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460645/commits/a52728a9b15eb5a052ba9ca47e4d0a0e7f6194d3
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes:
https://github.com/postgres/postgres/blob/4b324845ba5d24682b9b3708a769f00d160afbd7/doc/src/sgml/release-18.sgml

Fixes:
CVE-2025-12818
---
 pkgs/servers/sql/postgresql/libpq.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/libpq.nix b/pkgs/servers/sql/postgresql/libpq.nix
index 79cb7e76360f..32878f3660ab 100644
--- a/pkgs/servers/sql/postgresql/libpq.nix
+++ b/pkgs/servers/sql/postgresql/libpq.nix
@@ -40,14 +40,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libpq";
-  version = "18.0";
+  version = "18.1";
 
   src = fetchFromGitHub {
     owner = "postgres";
     repo = "postgres";
     # rev, not tag, on purpose: see generic.nix.
-    rev = "refs/tags/REL_18_0";
-    hash = "sha256-xA6gbJe4tIV9bYRFrdI4Rfy20ZwTkvyyjt7ZxvCFEec=";
+    # TODO: Move back to tag, when they appear upstream:
+    # rev = "refs/tags/REL_18_1";
+    rev = "4b324845ba5d24682b9b3708a769f00d160afbd7";
+    hash = "sha256-cZA2hWtr5RwsUrRWkvl/yvUzFPSfdtpyAKGXfrVUr0g=";
   };
 
   __structuredAttrs = true;
