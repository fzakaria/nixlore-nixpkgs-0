From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tcl-9_1: init at 9.1.0
Date: Wed, 30 Sep 2026 10:17:24 +0000
Message-ID: <568567.patch.208ed2cccadc@nixpkgs.nixlore.dev>
In-Reply-To: <568567@nixpkgs.nixlore.dev>
References: <568567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568567/commits/208ed2cccadc3ab25c2a61d2e3b559247dfdbfb0
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/tcl/9.1.nix | 20 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  1 +
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/development/interpreters/tcl/9.1.nix

diff --git a/pkgs/development/interpreters/tcl/9.1.nix b/pkgs/development/interpreters/tcl/9.1.nix
new file mode 100644
index 000000000000..a48800ad8e39
--- /dev/null
+++ b/pkgs/development/interpreters/tcl/9.1.nix
@@ -0,0 +1,20 @@
+{
+  callPackage,
+  fetchzip,
+  ...
+}@args:
+
+callPackage ./generic.nix (
+  args
+  // rec {
+    release = "9.1";
+    version = "${release}.0";
+
+    # Note: when updating, the hash in pkgs/development/libraries/tk/9.1.nix must also be updated!
+
+    src = fetchzip {
+      url = "mirror://sourceforge/tcl/tcl${version}-src.tar.gz";
+      hash = "sha256-iSJYZOQvzgvWA9/cD2jwOJsyuHIsryzw3fU+3bGH0cQ=";
+    };
+  }
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 301f9a00fe85..56d81bc4900a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4606,6 +4606,7 @@ with pkgs;
   tcl = tcl-8_6;
   tcl-8_6 = callPackage ../development/interpreters/tcl/8.6.nix { };
   tcl-9_0 = callPackage ../development/interpreters/tcl/9.0.nix { };
+  tcl-9_1 = callPackage ../development/interpreters/tcl/9.1.nix { };
 
   tclPackages = dontRecurseIntoAttrs tcl8Packages;
   # We don't need minor-versioned package sets thanks to the tcl stubs mechanism.
