From: "frectonz" <fraol0912@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.pglite_fusion: 0.0.7 -> 0.0.8
Date: Sun, 22 Nov 2026 09:07:31 +0000
Message-ID: <591651.patch.d9d98cd3e576@nixpkgs.nixlore.dev>
In-Reply-To: <591651@nixpkgs.nixlore.dev>
References: <591651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591651/commits/d9d98cd3e57671f02a063451b2f0cdbe153adb58
X-GitHub-Login: frectonz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pglite_fusion.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pglite_fusion.nix b/pkgs/servers/sql/postgresql/ext/pglite_fusion.nix
index cd2f25bfa0bd..f52ecb61c94f 100644
--- a/pkgs/servers/sql/postgresql/ext/pglite_fusion.nix
+++ b/pkgs/servers/sql/postgresql/ext/pglite_fusion.nix
@@ -1,6 +1,6 @@
 {
   buildPgrxExtension,
-  cargo-pgrx_0_18_0,
+  cargo-pgrx_0_19_1,
   fetchFromGitHub,
   lib,
   nix-update-script,
@@ -11,19 +11,19 @@
 }:
 buildPgrxExtension (finalAttrs: {
   inherit postgresql;
-  cargo-pgrx = cargo-pgrx_0_18_0;
+  cargo-pgrx = cargo-pgrx_0_19_1;
 
   pname = "pglite_fusion";
-  version = "0.0.7";
+  version = "0.0.8";
 
   src = fetchFromGitHub {
     owner = "frectonz";
     repo = "pglite-fusion";
-    tag = finalAttrs.version;
-    hash = "sha256-/BUA3bxp/5di6R574VtAaWqhMWrJYyt2Me3pMBtk76s=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GInkNJlrAoemswelBXBFSyChVl+XDqNY+HC4zNeY1EM=";
   };
 
-  cargoHash = "sha256-954nNwdMDE9tVOvql/fMR8J1pIq64AdKiKlBjl0yqRI=";
+  cargoHash = "sha256-Jk8I/1H0zdtZeMDgCMiZXGoUOKIM7XryD4lBIeHSziw=";
 
   # pgrx tests try to install the extension into the postgresql nix store
   doCheck = false;
