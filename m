From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] dovecot{,_pigeonhole}_2_3: rename to package.nix
Date: Wed, 18 Mar 2026 01:39:30 +0000
Message-ID: <500892.patch.42cc3e0d54a2@nixpkgs.nixlore.dev>
In-Reply-To: <500892@nixpkgs.nixlore.dev>
References: <500892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500892/commits/42cc3e0d54a21f7e183e9fe556291c237b0df774
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dovecot/2.3.nix                | 18 ------------------
 pkgs/by-name/do/dovecot/generic.nix            |  3 ++-
 pkgs/by-name/do/dovecot/package.nix            | 18 ++++++++++++++++++
 pkgs/by-name/do/dovecot_pigeonhole/0.5.nix     | 10 ----------
 pkgs/by-name/do/dovecot_pigeonhole/generic.nix |  3 ++-
 pkgs/by-name/do/dovecot_pigeonhole/package.nix | 10 ++++++++++
 pkgs/top-level/all-packages.nix                | 14 ++++++--------
 7 files changed, 38 insertions(+), 38 deletions(-)
 delete mode 100644 pkgs/by-name/do/dovecot/2.3.nix
 create mode 100644 pkgs/by-name/do/dovecot/package.nix
 delete mode 100644 pkgs/by-name/do/dovecot_pigeonhole/0.5.nix
 create mode 100644 pkgs/by-name/do/dovecot_pigeonhole/package.nix

diff --git a/pkgs/by-name/do/dovecot/2.3.nix b/pkgs/by-name/do/dovecot/2.3.nix
deleted file mode 100644
index 3b8ad371034e..000000000000
--- a/pkgs/by-name/do/dovecot/2.3.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-import ./generic.nix {
-  version = "2.3.21.1";
-  hash = "sha256-1THBB401r6AnZbnHGhIq+o+nR8v94O0mIX68Pv0miiE=";
-  patches = fetchpatch: [
-    # Fix loading extended modules.
-    ./load-extended-modules.patch
-    # fix openssl 3.0 compatibility
-    (fetchpatch {
-      url = "https://salsa.debian.org/debian/dovecot/-/raw/debian/1%252.3.19.1+dfsg1-2/debian/patches/Support-openssl-3.0.patch";
-      hash = "sha256-PbBB1jIY3jIC8Js1NY93zkV0gISGUq7Nc67Ul5tN7sw=";
-    })
-    (fetchpatch {
-      name = "dovecot-test-data-stack-drop-bogus-assertion.patch";
-      url = "https://github.com/dovecot/core/commit/9f642dd868db6e7401f24e4fb4031b5bdca8aae7.patch";
-      hash = "sha256-dAX80dRqOba9Fkzl11ChYJ6vqcgfkaw/o+TOQKCnnns=";
-    })
-  ];
-}
diff --git a/pkgs/by-name/do/dovecot/generic.nix b/pkgs/by-name/do/dovecot/generic.nix
index c9fc80dc6b47..6bdba0038bc6 100644
--- a/pkgs/by-name/do/dovecot/generic.nix
+++ b/pkgs/by-name/do/dovecot/generic.nix
@@ -33,7 +33,8 @@
   fetchpatch,
   rpcsvc-proto,
   libtirpc,
-  dovecot_pigeonhole,
+  dovecot_pigeonhole_0_5,
+  dovecot_pigeonhole ? dovecot_pigeonhole_0_5,
   withApparmor ? false,
   libapparmor,
   withLDAP ? true,
diff --git a/pkgs/by-name/do/dovecot/package.nix b/pkgs/by-name/do/dovecot/package.nix
new file mode 100644
index 000000000000..3b8ad371034e
--- /dev/null
+++ b/pkgs/by-name/do/dovecot/package.nix
@@ -0,0 +1,18 @@
+import ./generic.nix {
+  version = "2.3.21.1";
+  hash = "sha256-1THBB401r6AnZbnHGhIq+o+nR8v94O0mIX68Pv0miiE=";
+  patches = fetchpatch: [
+    # Fix loading extended modules.
+    ./load-extended-modules.patch
+    # fix openssl 3.0 compatibility
+    (fetchpatch {
+      url = "https://salsa.debian.org/debian/dovecot/-/raw/debian/1%252.3.19.1+dfsg1-2/debian/patches/Support-openssl-3.0.patch";
+      hash = "sha256-PbBB1jIY3jIC8Js1NY93zkV0gISGUq7Nc67Ul5tN7sw=";
+    })
+    (fetchpatch {
+      name = "dovecot-test-data-stack-drop-bogus-assertion.patch";
+      url = "https://github.com/dovecot/core/commit/9f642dd868db6e7401f24e4fb4031b5bdca8aae7.patch";
+      hash = "sha256-dAX80dRqOba9Fkzl11ChYJ6vqcgfkaw/o+TOQKCnnns=";
+    })
+  ];
+}
diff --git a/pkgs/by-name/do/dovecot_pigeonhole/0.5.nix b/pkgs/by-name/do/dovecot_pigeonhole/0.5.nix
deleted file mode 100644
index 4de2e7419269..000000000000
--- a/pkgs/by-name/do/dovecot_pigeonhole/0.5.nix
+++ /dev/null
@@ -1,10 +0,0 @@
-import ./generic.nix {
-  version = "0.5.21.1";
-  url =
-    {
-      version,
-      dovecotMajorMinor,
-    }:
-    "https://pigeonhole.dovecot.org/releases/${dovecotMajorMinor}/dovecot-${dovecotMajorMinor}-pigeonhole-${version}.tar.gz";
-  hash = "sha256-andOWZmgWYIPATEk0V+mHmReL+quG81azwPkBMoo9OE=";
-}
diff --git a/pkgs/by-name/do/dovecot_pigeonhole/generic.nix b/pkgs/by-name/do/dovecot_pigeonhole/generic.nix
index f3e643bf4188..4a50465af72e 100644
--- a/pkgs/by-name/do/dovecot_pigeonhole/generic.nix
+++ b/pkgs/by-name/do/dovecot_pigeonhole/generic.nix
@@ -9,7 +9,8 @@
   stdenv,
   fetchpatch,
   fetchzip,
-  dovecot,
+  dovecot_2_3,
+  dovecot ? dovecot_2_3,
   openssl,
   libstemmer,
   perl,
diff --git a/pkgs/by-name/do/dovecot_pigeonhole/package.nix b/pkgs/by-name/do/dovecot_pigeonhole/package.nix
new file mode 100644
index 000000000000..4de2e7419269
--- /dev/null
+++ b/pkgs/by-name/do/dovecot_pigeonhole/package.nix
@@ -0,0 +1,10 @@
+import ./generic.nix {
+  version = "0.5.21.1";
+  url =
+    {
+      version,
+      dovecotMajorMinor,
+    }:
+    "https://pigeonhole.dovecot.org/releases/${dovecotMajorMinor}/dovecot-${dovecotMajorMinor}-pigeonhole-${version}.tar.gz";
+  hash = "sha256-andOWZmgWYIPATEk0V+mHmReL+quG81azwPkBMoo9OE=";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c8372b619dde..2e5bc8786d6e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8098,17 +8098,15 @@ with pkgs;
 
   dodgy = with python3Packages; toPythonApplication dodgy;
 
-  dovecot_2_3 = callPackage ../by-name/do/dovecot/2.3.nix {
-    dovecot_pigeonhole = dovecot_pigeonhole_0_5;
+  dovecot_2_3 = dovecot;
+  dovecot_2_4 = callPackage ../by-name/do/dovecot/2.4.nix {
+    dovecot_pigeonhole = dovecot_pigeonhole_2_4;
   };
-  dovecot_2_4 = callPackage ../by-name/do/dovecot/2.4.nix { };
-  dovecot = dovecot_2_4;
 
-  dovecot_pigeonhole_0_5 = callPackage ../by-name/do/dovecot_pigeonhole/0.5.nix {
-    dovecot = dovecot_2_3;
+  dovecot_pigeonhole_0_5 = dovecot_pigeonhole;
+  dovecot_pigeonhole_2_4 = callPackage ../by-name/do/dovecot_pigeonhole/2.4.nix {
+    dovecot = dovecot_2_4;
   };
-  dovecot_pigeonhole_2_4 = callPackage ../by-name/do/dovecot_pigeonhole/2.4.nix { };
-  dovecot_pigeonhole = dovecot_pigeonhole_2_4;
 
   inherit (callPackages ../servers/firebird { })
     firebird_4
