From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] hdf5-threadsafe: migrate to by-name
Date: Wed, 15 Apr 2026 13:27:16 +0000
Message-ID: <510302.patch.2ee892ee2d50@nixpkgs.nixlore.dev>
In-Reply-To: <510302@nixpkgs.nixlore.dev>
References: <510302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510302/commits/2ee892ee2d50caffd729fdda85a5ee8866d918a4
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdf5-threadsafe/package.nix | 12 ++++++++++++
 pkgs/top-level/all-packages.nix             |  5 -----
 2 files changed, 12 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/hd/hdf5-threadsafe/package.nix

diff --git a/pkgs/by-name/hd/hdf5-threadsafe/package.nix b/pkgs/by-name/hd/hdf5-threadsafe/package.nix
new file mode 100644
index 000000000000..21a213e5fc77
--- /dev/null
+++ b/pkgs/by-name/hd/hdf5-threadsafe/package.nix
@@ -0,0 +1,12 @@
+{
+  hdf5,
+  ...
+}@args:
+
+hdf5.override (
+  {
+    cppSupport = false;
+    threadsafe = true;
+  }
+  // removeAttrs args [ "hdf5" ]
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7c3131687cdd..5765e4ee1cf2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2519,11 +2519,6 @@ with pkgs;
 
   hareThirdParty = recurseIntoAttrs (callPackage ./hare-third-party.nix { });
 
-  hdf5-threadsafe = hdf5.override {
-    cppSupport = false;
-    threadsafe = true;
-  };
-
   highlight = callPackage ../tools/text/highlight {
     lua = lua5;
   };
