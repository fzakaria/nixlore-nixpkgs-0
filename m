From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] hdf5-threadsafe: move to pkgs/by-name/
Date: Sat, 07 Nov 2026 20:29:08 +0000
Message-ID: <584675.patch.a0b6133b3579@nixpkgs.nixlore.dev>
In-Reply-To: <584675@nixpkgs.nixlore.dev>
References: <584675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584675/commits/a0b6133b35799dc7322e14a1b5e5612de59d5b51
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdf5-threadsafe/package.nix | 20 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  5 -----
 2 files changed, 20 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/hd/hdf5-threadsafe/package.nix

diff --git a/pkgs/by-name/hd/hdf5-threadsafe/package.nix b/pkgs/by-name/hd/hdf5-threadsafe/package.nix
new file mode 100644
index 000000000000..cc6cd625e420
--- /dev/null
+++ b/pkgs/by-name/hd/hdf5-threadsafe/package.nix
@@ -0,0 +1,20 @@
+{
+  lib,
+  hdf5,
+  ...
+}@args:
+
+lib.pipe args [
+  (
+    attrs:
+    removeAttrs attrs [
+      "lib"
+      "hdf5"
+    ]
+  )
+  (lib.mergeAttrs {
+    cppSupport = false;
+    threadsafe = true;
+  })
+  hdf5.override
+]
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bd7b61525c29..463f0c99b1ea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2054,11 +2054,6 @@ with pkgs;
 
   hareThirdParty = recurseIntoAttrs (callPackage ./hare-third-party.nix { });
 
-  hdf5-threadsafe = hdf5.override {
-    cppSupport = false;
-    threadsafe = true;
-  };
-
   host = bind.host;
 
   hpccm = with python3Packages; toPythonApplication hpccm;
