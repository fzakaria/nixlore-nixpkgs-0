From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] dovecot{,_pigeonhole}_2_4: rename to package.nix
Date: Mon, 09 Feb 2026 09:59:53 +0000
Message-ID: <488676.patch.9637da3c9b7b@nixpkgs.nixlore.dev>
In-Reply-To: <488676@nixpkgs.nixlore.dev>
References: <488676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488676/commits/9637da3c9b7b66368a4fb1dbd0bcbce1626aa2b2
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dovecot/2.4.nix                |  8 --------
 pkgs/by-name/do/dovecot/package.nix            |  8 ++++++++
 pkgs/by-name/do/dovecot_pigeonhole/2.4.nix     | 17 -----------------
 pkgs/by-name/do/dovecot_pigeonhole/package.nix | 17 +++++++++++++++++
 pkgs/top-level/all-packages.nix                |  4 ----
 5 files changed, 25 insertions(+), 29 deletions(-)
 delete mode 100644 pkgs/by-name/do/dovecot/2.4.nix
 create mode 100644 pkgs/by-name/do/dovecot/package.nix
 delete mode 100644 pkgs/by-name/do/dovecot_pigeonhole/2.4.nix
 create mode 100644 pkgs/by-name/do/dovecot_pigeonhole/package.nix

diff --git a/pkgs/by-name/do/dovecot/2.4.nix b/pkgs/by-name/do/dovecot/2.4.nix
deleted file mode 100644
index 388cb6101cc4..000000000000
--- a/pkgs/by-name/do/dovecot/2.4.nix
+++ /dev/null
@@ -1,8 +0,0 @@
-import ./generic.nix {
-  version = "2.4.2";
-  hash = "sha256-uOW0gOernPRb+3fkupTISiQ34An0HEMFrdH0mjmFLKQ=";
-  patches = _: [
-    # Fix loading extended modules.
-    ./load-extended-modules.patch
-  ];
-}
diff --git a/pkgs/by-name/do/dovecot/package.nix b/pkgs/by-name/do/dovecot/package.nix
new file mode 100644
index 000000000000..388cb6101cc4
--- /dev/null
+++ b/pkgs/by-name/do/dovecot/package.nix
@@ -0,0 +1,8 @@
+import ./generic.nix {
+  version = "2.4.2";
+  hash = "sha256-uOW0gOernPRb+3fkupTISiQ34An0HEMFrdH0mjmFLKQ=";
+  patches = _: [
+    # Fix loading extended modules.
+    ./load-extended-modules.patch
+  ];
+}
diff --git a/pkgs/by-name/do/dovecot_pigeonhole/2.4.nix b/pkgs/by-name/do/dovecot_pigeonhole/2.4.nix
deleted file mode 100644
index 76e88ca921f7..000000000000
--- a/pkgs/by-name/do/dovecot_pigeonhole/2.4.nix
+++ /dev/null
@@ -1,17 +0,0 @@
-import ./generic.nix {
-  version = "2.4.2";
-  url =
-    {
-      version,
-      dovecotMajorMinor,
-    }:
-    "https://pigeonhole.dovecot.org/releases/${dovecotMajorMinor}/dovecot-pigeonhole-${version}.tar.gz";
-  hash = "sha256-nXiBii9LGe6VkGKkUBpvlntuvkQbqhAOqeSwwJb/ghE=";
-  patches = fetchpatch: [
-    # https://github.com/NixOS/nixpkgs/pull/388463#issuecomment-3066016707
-    (fetchpatch {
-      url = "https://github.com/dovecot/pigeonhole/commit/517d74aa1d98b853b72608ce722bc58009c0f4a9.patch";
-      hash = "sha256-BLBz9ZhOGEIIitnXG0uM6bZBRNnQBy4K2IJlh1+Un50=";
-    })
-  ];
-}
diff --git a/pkgs/by-name/do/dovecot_pigeonhole/package.nix b/pkgs/by-name/do/dovecot_pigeonhole/package.nix
new file mode 100644
index 000000000000..76e88ca921f7
--- /dev/null
+++ b/pkgs/by-name/do/dovecot_pigeonhole/package.nix
@@ -0,0 +1,17 @@
+import ./generic.nix {
+  version = "2.4.2";
+  url =
+    {
+      version,
+      dovecotMajorMinor,
+    }:
+    "https://pigeonhole.dovecot.org/releases/${dovecotMajorMinor}/dovecot-pigeonhole-${version}.tar.gz";
+  hash = "sha256-nXiBii9LGe6VkGKkUBpvlntuvkQbqhAOqeSwwJb/ghE=";
+  patches = fetchpatch: [
+    # https://github.com/NixOS/nixpkgs/pull/388463#issuecomment-3066016707
+    (fetchpatch {
+      url = "https://github.com/dovecot/pigeonhole/commit/517d74aa1d98b853b72608ce722bc58009c0f4a9.patch";
+      hash = "sha256-BLBz9ZhOGEIIitnXG0uM6bZBRNnQBy4K2IJlh1+Un50=";
+    })
+  ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c8372b619dde..db665263feec 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8101,14 +8101,10 @@ with pkgs;
   dovecot_2_3 = callPackage ../by-name/do/dovecot/2.3.nix {
     dovecot_pigeonhole = dovecot_pigeonhole_0_5;
   };
-  dovecot_2_4 = callPackage ../by-name/do/dovecot/2.4.nix { };
-  dovecot = dovecot_2_4;
 
   dovecot_pigeonhole_0_5 = callPackage ../by-name/do/dovecot_pigeonhole/0.5.nix {
     dovecot = dovecot_2_3;
   };
-  dovecot_pigeonhole_2_4 = callPackage ../by-name/do/dovecot_pigeonhole/2.4.nix { };
-  dovecot_pigeonhole = dovecot_pigeonhole_2_4;
 
   inherit (callPackages ../servers/firebird { })
     firebird_4
