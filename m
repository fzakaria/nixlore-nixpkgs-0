From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnucap.plugins.verilog: use upstream patch
Date: Tue, 08 Sep 2026 08:16:03 +0000
Message-ID: <561185.patch.68ad9022e949@nixpkgs.nixlore.dev>
In-Reply-To: <561185@nixpkgs.nixlore.dev>
References: <561185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561185/commits/68ad9022e949068a5d7a40e83bf120c4eff8d03d
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an improved version of the patch was accepted upstream.
---
 .../by-name/gn/gnucap/modelgen-verilog-format.patch | 13 -------------
 pkgs/by-name/gn/gnucap/modelgen-verilog.nix         |  8 +++++++-
 2 files changed, 7 insertions(+), 14 deletions(-)
 delete mode 100644 pkgs/by-name/gn/gnucap/modelgen-verilog-format.patch

diff --git a/pkgs/by-name/gn/gnucap/modelgen-verilog-format.patch b/pkgs/by-name/gn/gnucap/modelgen-verilog-format.patch
deleted file mode 100644
index 2984cc6d5499..000000000000
--- a/pkgs/by-name/gn/gnucap/modelgen-verilog-format.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/mgvams/mg_task_write.cc b/mgvams/mg_task_write.cc
-index b67288c..56b0e67 100644
---- a/mgvams/mg_task_write.cc
-+++ b/mgvams/mg_task_write.cc
-@@ -162,7 +162,7 @@ public: //overrides
-       o______ "a0 += \"" << end() << "\";\n";
-     }else{
-     }
--    o______ "fprintf(stdout, a0.c_str()";
-+    o______ "fprintf(stdout, \"%s\", a0.c_str()";
-     for(size_t i=1; i<num_args(); ++i) {
-       o << ", plain_value(a" << i << ")";
-     }
diff --git a/pkgs/by-name/gn/gnucap/modelgen-verilog.nix b/pkgs/by-name/gn/gnucap/modelgen-verilog.nix
index 961384c83f9e..ed600c17f7c2 100644
--- a/pkgs/by-name/gn/gnucap/modelgen-verilog.nix
+++ b/pkgs/by-name/gn/gnucap/modelgen-verilog.nix
@@ -1,5 +1,6 @@
 {
   fetchgit,
+  fetchpatch,
   gnucap,
   installShellFiles,
   lib,
@@ -16,7 +17,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-GfMfwSZOpi/NKWLporb8pVEeNthxWV7gIxbeiebo3Fk=";
   };
   patches = [
-    ./modelgen-verilog-format.patch
+    # Make build work with `-Werror=format-security`
+    (fetchpatch {
+      name = "gnucap-modelgen-verilog-fprintf.patch";
+      url = "https://codeberg.org/gnucap/gnucap-modelgen-verilog/commit/172fc7cddb66b79febab3b87fc1b9e87bee80308.patch";
+      hash = "sha256-oURJ96qr7RnT6Pn5+GRO1k9K/8CLXfOfdoZgWYO8a58=";
+    })
   ];
 
   nativeBuildInputs = [
