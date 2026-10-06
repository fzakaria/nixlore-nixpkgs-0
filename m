From: "Mike Mueller" <mike@subfocal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cgdb: ensure VERSION file exists
Date: Tue, 06 Oct 2026 03:33:02 +0000
Message-ID: <570729.patch.f27becf6c71e@nixpkgs.nixlore.dev>
In-Reply-To: <570729@nixpkgs.nixlore.dev>
References: <570729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570729/commits/f27becf6c71eb957e25bb1bdffb9c381b4ebfb99
X-GitHub-Login: mmueller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise the built executable will have a blank version identifier.
---
 pkgs/by-name/cg/cgdb/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cg/cgdb/package.nix b/pkgs/by-name/cg/cgdb/package.nix
index 95771708c162..6943abac25f3 100644
--- a/pkgs/by-name/cg/cgdb/package.nix
+++ b/pkgs/by-name/cg/cgdb/package.nix
@@ -40,9 +40,10 @@ stdenv.mkDerivation (finalAttrs: {
     "--warnings=no-portability"
   ];
 
+  # VERSION file must exist with the cgdb version
   preAutoreconf = ''
-    export AUTOMAKE_FLAGS="--foreign --add-missing --copy
-    export CGDB_VERSION=${finalAttrs.version}"
+    export AUTOMAKE_FLAGS="--foreign --add-missing --copy"
+    echo ${finalAttrs.version} > VERSION
   '';
 
   strictDeps = true;
