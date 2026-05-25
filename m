From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zod: move env variables into env
Date: Mon, 25 May 2026 13:01:40 +0000
Message-ID: <524007.patch.cffa0be3270f@nixpkgs.nixlore.dev>
In-Reply-To: <524007@nixpkgs.nixlore.dev>
References: <524007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524007/commits/cffa0be3270f0f090b7063dcc24ba4824834df81
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zod/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zo/zod/package.nix b/pkgs/by-name/zo/zod/package.nix
index 161bf682b19e..577a0804e424 100644
--- a/pkgs/by-name/zo/zod/package.nix
+++ b/pkgs/by-name/zo/zod/package.nix
@@ -39,7 +39,9 @@ let
     coreutils
   ];
   hardeningDisable = [ "format" ];
-  NIX_LDFLAGS = "-L${libmysqlclient}/lib/mysql";
+  env = {
+    NIX_LDFLAGS = "-L${libmysqlclient}/lib/mysql";
+  };
   zod_engine = stdenv.mkDerivation {
     inherit
       version
@@ -48,7 +50,7 @@ let
       nativeBuildInputs
       buildInputs
       hardeningDisable
-      NIX_LDFLAGS
+      env
       ;
     pname = "zod-engine-engine";
     enableParallelBuilding = true;
@@ -67,7 +69,7 @@ let
       nativeBuildInputs
       buildInputs
       hardeningDisable
-      NIX_LDFLAGS
+      env
       ;
     pname = "zod-engine-map_editor";
     enableParallelBuilding = true;
