From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/36] tclPackages.tcl-lmdb: use finalAttrs, tag
Date: Mon, 10 Aug 2026 13:22:27 +0000
Message-ID: <551143.patch.bd788fab0f91@nixpkgs.nixlore.dev>
In-Reply-To: <551143@nixpkgs.nixlore.dev>
References: <551143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551143/commits/bd788fab0f911e74e9b8d284c7fafd2f4af60395
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/tcl-modules/by-name/tc/tcl-lmdb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tcl-modules/by-name/tc/tcl-lmdb/package.nix b/pkgs/development/tcl-modules/by-name/tc/tcl-lmdb/package.nix
index efd7658658e4..cf3add943c11 100644
--- a/pkgs/development/tcl-modules/by-name/tc/tcl-lmdb/package.nix
+++ b/pkgs/development/tcl-modules/by-name/tc/tcl-lmdb/package.nix
@@ -5,14 +5,14 @@
   lmdb,
 }:
 
-mkTclDerivation rec {
+mkTclDerivation (finalAttrs: {
   pname = "tcl-lmdb";
   version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "ray2501";
     repo = "tcl-lmdb";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-HrR8VQ9cE9jkESqvKkLnYbZLErUVxau2z8xcFImH9lc=";
   };
 
@@ -32,4 +32,4 @@ mkTclDerivation rec {
     maintainers = with lib.maintainers; [ fgaz ];
     platforms = lib.platforms.all;
   };
-}
+})
