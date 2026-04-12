From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] task-keeper: 0.30.1 -> 0.33.0
Date: Sun, 12 Apr 2026 09:28:16 +0000
Message-ID: <509219.patch.38e02414f1dd@nixpkgs.nixlore.dev>
In-Reply-To: <509219@nixpkgs.nixlore.dev>
References: <509219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509219/commits/38e02414f1dda4cd79460e40226afbabcee3277d
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/task-keeper/package.nix   | 60 +++++++++++++++++++++--
 pkgs/by-name/ta/task-keeper/version.patch | 13 +++++
 2 files changed, 69 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/ta/task-keeper/version.patch

diff --git a/pkgs/by-name/ta/task-keeper/package.nix b/pkgs/by-name/ta/task-keeper/package.nix
index dcc01b1cc75e..51ac41f7b6a8 100644
--- a/pkgs/by-name/ta/task-keeper/package.nix
+++ b/pkgs/by-name/ta/task-keeper/package.nix
@@ -2,34 +2,86 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  just,
   openssl,
   pkg-config,
+  runCommand,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "task-keeper";
-  version = "0.30.1";
+  version = "0.33.0";
 
   src = fetchFromGitHub {
     owner = "linux-china";
     repo = "task-keeper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/ZmwCvoYdX733c5QkUE0KuUdHeibJkXD5wNHR7Cr7aU=";
+    hash = "sha256-pSMF0ORwHUV9H6RAMRaEt/A61MVIj5cQcsY+wDDyAwk=";
+  };
+
+  patches = [
+    # https://github.com/linux-china/task-keeper/pull/20
+    ./version.patch
+  ];
+
+  env = {
+    OPENSSL_NO_VENDOR = 1;
   };
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ openssl ];
 
-  cargoHash = "sha256-Z56p2jeHvNAT4Pwl8kt1l9RopYCKk5Tt/XWZ7AqIFYw=";
+  cargoHash = "sha256-leQpeB145seO2mPg+eqA3S5ATbRBzsXj9cWNsVpXF+U=";
 
   # tests depend on many packages (java, node, python, sbt, ...) - which I'm not currently willing to set up 😅
   doCheck = false;
 
+  passthru = {
+    tests = {
+      makefile =
+        runCommand "task-keeper-makefile-test"
+          {
+            nativeBuildInputs = [ finalAttrs.finalPackage ];
+          }
+          ''
+            printf "nix-test-task:\n\techo 2047" > Makefile
+            tk > output.txt
+            grep -qF -- "make: Makefile" output.txt
+            grep -qF -- "-- nix-test-task" output.txt
+            tk nix-test-task > output.txt
+            grep -qF -- "[tk] execute nix-test-task from make" output.txt
+            grep -qF -- "echo 2047" output.txt
+            touch $out
+          '';
+      justfile =
+        runCommand "task-keeper-justfile-test"
+          {
+            nativeBuildInputs = [
+              finalAttrs.finalPackage
+              just
+            ];
+          }
+          ''
+            printf "nix-test-just-task:\n\techo 4095" > Justfile
+            tk > output.txt
+            grep -qF -- "just: Justfile" output.txt
+            grep -qF -- "-- nix-test-just-task" output.txt
+            tk nix-test-just-task > stdout.txt 2> stderr.txt
+            grep -qF -- "[tk] execute nix-test-just-task from just" stdout.txt
+            grep -qF -- "echo 4095" stderr.txt
+            touch $out
+          '';
+    };
+  };
+
   meta = {
     homepage = "https://github.com/linux-china/task-keeper";
     description = "CLI to manage tasks from different task runners or package managers";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ tennox ];
+    maintainers = with lib.maintainers; [
+      tennox
+      DimitarNestorov
+    ];
     mainProgram = "tk";
   };
 })
diff --git a/pkgs/by-name/ta/task-keeper/version.patch b/pkgs/by-name/ta/task-keeper/version.patch
new file mode 100644
index 000000000000..2f0326529128
--- /dev/null
+++ b/pkgs/by-name/ta/task-keeper/version.patch
@@ -0,0 +1,13 @@
+diff --git a/src/app.rs b/src/app.rs
+index 77eaee4..daf3633 100644
+--- a/src/app.rs
++++ b/src/app.rs
+@@ -1,7 +1,7 @@
+ //! clap App for command cli
+ use clap::{Command, Arg, ArgAction};
+ 
+-pub const VERSION: &str = "0.32.0";
++pub const VERSION: &str = "0.33.0";
+ 
+ pub fn build_app() -> Command {
+     Command::new("tk")
