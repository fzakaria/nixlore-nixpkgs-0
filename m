From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnucap-modelgen-verilog: 20240220 -> 20260729-dev
Date: Mon, 06 Apr 2026 12:38:52 +0000
Message-ID: <507259.patch.01c5fee63209@nixpkgs.nixlore.dev>
In-Reply-To: <507259@nixpkgs.nixlore.dev>
References: <507259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507259/commits/01c5fee632096f88259d526e2e88a32ae8d16666
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 20240220 doesn't compile anymore with the latest gnucap
version
---
 .../by-name/gn/gnucap/modelgen-verilog-format.patch | 13 +++++++++++++
 pkgs/by-name/gn/gnucap/modelgen-verilog.nix         |  7 +++++--
 2 files changed, 18 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnucap/modelgen-verilog-format.patch

diff --git a/pkgs/by-name/gn/gnucap/modelgen-verilog-format.patch b/pkgs/by-name/gn/gnucap/modelgen-verilog-format.patch
new file mode 100644
index 000000000000..2984cc6d5499
--- /dev/null
+++ b/pkgs/by-name/gn/gnucap/modelgen-verilog-format.patch
@@ -0,0 +1,13 @@
+diff --git a/mgvams/mg_task_write.cc b/mgvams/mg_task_write.cc
+index b67288c..56b0e67 100644
+--- a/mgvams/mg_task_write.cc
++++ b/mgvams/mg_task_write.cc
+@@ -162,7 +162,7 @@ public: //overrides
+       o______ "a0 += \"" << end() << "\";\n";
+     }else{
+     }
+-    o______ "fprintf(stdout, a0.c_str()";
++    o______ "fprintf(stdout, \"%s\", a0.c_str()";
+     for(size_t i=1; i<num_args(); ++i) {
+       o << ", plain_value(a" << i << ")";
+     }
diff --git a/pkgs/by-name/gn/gnucap/modelgen-verilog.nix b/pkgs/by-name/gn/gnucap/modelgen-verilog.nix
index 54e74d3c7d72..961384c83f9e 100644
--- a/pkgs/by-name/gn/gnucap/modelgen-verilog.nix
+++ b/pkgs/by-name/gn/gnucap/modelgen-verilog.nix
@@ -8,13 +8,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnucap-modelgen-verilog";
-  version = "20240220";
+  version = "20260729-dev";
 
   src = fetchgit {
     url = "https://https.git.savannah.gnu.org/git/gnucap/gnucap-modelgen-verilog.git";
     tag = finalAttrs.version;
-    hash = "sha256-hDH+aUuCjr5JK2UOy1diNXJaqt6Lrw4GgiiZmQ/SaQs=";
+    hash = "sha256-GfMfwSZOpi/NKWLporb8pVEeNthxWV7gIxbeiebo3Fk=";
   };
+  patches = [
+    ./modelgen-verilog-format.patch
+  ];
 
   nativeBuildInputs = [
     installShellFiles
