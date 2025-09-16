From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jemalloc: add java variant
Date: Tue, 16 Sep 2025 03:56:02 +0000
Message-ID: <443329.patch.247e09767a34@nixpkgs.nixlore.dev>
In-Reply-To: <443329@nixpkgs.nixlore.dev>
References: <443329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443329/commits/247e09767a34eae4b8ec380e2d37f9264e16d63b
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/jemalloc/java.nix | 17 +++++++++++++++++
 pkgs/top-level/all-packages.nix              |  9 +++++++++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/libraries/jemalloc/java.nix

diff --git a/pkgs/development/libraries/jemalloc/java.nix b/pkgs/development/libraries/jemalloc/java.nix
new file mode 100644
index 000000000000..1734e85eecfb
--- /dev/null
+++ b/pkgs/development/libraries/jemalloc/java.nix
@@ -0,0 +1,17 @@
+{
+  lib,
+  stdenv,
+  jemalloc,
+  unprefixed ? false,
+}:
+
+jemalloc.overrideAttrs (oldAttrs: {
+  configureFlags =
+    oldAttrs.configureFlags
+    ++ [
+      "--with-private-namespace=je_"
+    ]
+    ++ lib.optionals (!unprefixed) [
+      "--with-jemalloc-prefix=je_"
+    ];
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9e60748213ea..d43fd1e7e9aa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7933,6 +7933,15 @@ with pkgs;
 
   jemalloc = callPackage ../development/libraries/jemalloc { };
 
+  inherit
+    ({
+      jemalloc-java = callPackage ../development/libraries/jemalloc/java.nix { };
+      jemalloc-java-unprefixed = jemalloc-java.override { unprefixed = true; };
+    })
+    jemalloc-java
+    jemalloc-java-unprefixed
+    ;
+
   rust-jemalloc-sys = callPackage ../development/libraries/jemalloc/rust.nix { };
   rust-jemalloc-sys-unprefixed = rust-jemalloc-sys.override { unprefixed = true; };
 
