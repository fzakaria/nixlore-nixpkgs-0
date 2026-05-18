From: =?utf-8?q?L=C3=A9ana_=E6=B1=9F?= <leana.jiang+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.janeStreet: patch core_unix for correct version output
Date: Mon, 18 May 2026 13:01:15 +0000
Message-ID: <521567.patch.642ebdbe5ada@nixpkgs.nixlore.dev>
In-Reply-To: <521567@nixpkgs.nixlore.dev>
References: <521567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521567/commits/642ebdbe5ada3c54a6744e8ce35c9781b34e9114
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/janestreet/0.17.nix         |  8 +++++-
 .../insert_version_core_unix/default.nix      |  5 ++++
 .../version-patch.patch                       | 25 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  1 +
 4 files changed, 38 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/ocaml-modules/janestreet/insert_version_core_unix/default.nix
 create mode 100644 pkgs/development/ocaml-modules/janestreet/insert_version_core_unix/version-patch.patch

diff --git a/pkgs/development/ocaml-modules/janestreet/0.17.nix b/pkgs/development/ocaml-modules/janestreet/0.17.nix
index 1250dfe2b447..d639ace4869d 100644
--- a/pkgs/development/ocaml-modules/janestreet/0.17.nix
+++ b/pkgs/development/ocaml-modules/janestreet/0.17.nix
@@ -6,6 +6,7 @@
   lib,
   openssl,
   zstd,
+  replaceVars,
 }:
 
 let
@@ -524,11 +525,16 @@ with self;
       timezone
       spawn
     ];
+    patches = [
+      (import ./insert_version_core_unix {
+        inherit replaceVars;
+        version = "0.17";
+      })
+    ];
     postPatch = ''
       patchShebangs unix_pseudo_terminal/src/discover.sh
     '';
     doCheck = false; # command_validate_parsing.exe is not specified in test build deps
-
   };
 
   csvfields = janePackage {
diff --git a/pkgs/development/ocaml-modules/janestreet/insert_version_core_unix/default.nix b/pkgs/development/ocaml-modules/janestreet/insert_version_core_unix/default.nix
new file mode 100644
index 000000000000..0872fb3d4e96
--- /dev/null
+++ b/pkgs/development/ocaml-modules/janestreet/insert_version_core_unix/default.nix
@@ -0,0 +1,5 @@
+{
+  replaceVars,
+  version,
+}:
+replaceVars ./version-patch.patch { JANESTREET_MISSING_VERSION = version; }
diff --git a/pkgs/development/ocaml-modules/janestreet/insert_version_core_unix/version-patch.patch b/pkgs/development/ocaml-modules/janestreet/insert_version_core_unix/version-patch.patch
new file mode 100644
index 000000000000..3f00a406687a
--- /dev/null
+++ b/pkgs/development/ocaml-modules/janestreet/insert_version_core_unix/version-patch.patch
@@ -0,0 +1,25 @@
+diff --git a/command_unix/src/command_unix.ml b/command_unix/src/command_unix.ml
+index 5527c39..b2f7600 100644
+--- a/command_unix/src/command_unix.ml
++++ b/command_unix/src/command_unix.ml
+@@ -20,7 +20,7 @@ module For_unix = Command.Private.For_unix (struct
+   end
+ end)
+
+-let run = For_unix.run
++let run = For_unix.run ~version:"@JANESTREET_MISSING_VERSION@"
+ let shape = For_unix.shape
+
+ module Deprecated = struct
+diff --git a/command_unix/src/command_unix.mli b/command_unix/src/command_unix.mli
+index d9e81b3..93aeaac 100644
+--- a/command_unix/src/command_unix.mli
++++ b/command_unix/src/command_unix.mli
+@@ -32,7 +32,6 @@ open! Core
+ val run
+   :  ?add_validate_parsing_flag:bool
+   -> ?verbose_on_parse_error:bool
+-  -> ?version:string
+   -> ?build_info:string
+   -> ?argv:string list
+   -> ?extend:(string list -> string list)
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index afd6eefd8e99..a04191b282d4 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -938,6 +938,7 @@ let
                 lib
                 openssl
                 zstd
+                replaceVars
                 ;
             }
           else if lib.versionOlder "4.13.1" ocaml.version then
