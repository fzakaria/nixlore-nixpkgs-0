From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] lomiri.lomiri-polkit-agent: Fix test compatibility with libnotify 0.8.8
Date: Mon, 23 Feb 2026 21:51:50 +0000
Message-ID: <493457.patch.a3b5d348d707@nixpkgs.nixlore.dev>
In-Reply-To: <493457@nixpkgs.nixlore.dev>
References: <493457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493457/commits/a3b5d348d707849162ca9a92feda4c4e37f6d6d0
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...1001-Fix-compat-with-libnotify-0.8.8.patch | 36 +++++++++++++++++++
 .../services/lomiri-polkit-agent/default.nix  |  5 +++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/desktops/lomiri/services/lomiri-polkit-agent/1001-Fix-compat-with-libnotify-0.8.8.patch

diff --git a/pkgs/desktops/lomiri/services/lomiri-polkit-agent/1001-Fix-compat-with-libnotify-0.8.8.patch b/pkgs/desktops/lomiri/services/lomiri-polkit-agent/1001-Fix-compat-with-libnotify-0.8.8.patch
new file mode 100644
index 000000000000..a741c5442cd0
--- /dev/null
+++ b/pkgs/desktops/lomiri/services/lomiri-polkit-agent/1001-Fix-compat-with-libnotify-0.8.8.patch
@@ -0,0 +1,36 @@
+From df28165c0955ab963aeda41ffda86651115f4efb Mon Sep 17 00:00:00 2001
+From: OPNA2608 <opna2608@protonmail.com>
+Date: Tue, 24 Feb 2026 21:04:37 +0100
+Subject: [PATCH] tests/authentication-test.cpp: Fix compat with libnotify
+ 0.8.8
+
+---
+ tests/authentication-test.cpp | 8 ++++++--
+ 1 file changed, 6 insertions(+), 2 deletions(-)
+
+diff --git a/tests/authentication-test.cpp b/tests/authentication-test.cpp
+index 8c74867..2fee42d 100644
+--- a/tests/authentication-test.cpp
++++ b/tests/authentication-test.cpp
+@@ -245,12 +245,16 @@ TEST_F(AuthenticationTest, BasicRequest)
+     EXPECT_EQ("Cancel", dialogs[0].actions[3]);
+ 
+     /* Hints */
+-#if (NOTIFY_VERSION_MAJOR >= 0) && (NOTIFY_VERSION_MINOR >= 8)
++#if NOTIFY_CHECK_VERSION(0, 8, 0)
++#if NOTIFY_CHECK_VERSION(0, 8, 8)
++    EXPECT_EQ(4, dialogs[0].hints.size());
++#else
+     EXPECT_EQ(3, dialogs[0].hints.size());
++#endif // NOTIFY_CHECK_VERSION(0, 8, 8)
+     EXPECT_NE(dialogs[0].hints.end(), dialogs[0].hints.find("sender-pid"));
+ #else
+     EXPECT_EQ(2, dialogs[0].hints.size());
+-#endif
++#endif // NOTIFY_CHECK_VERSION(0, 8, 0)
+     EXPECT_NE(dialogs[0].hints.end(), dialogs[0].hints.find("x-lomiri-snap-decisions"));
+     EXPECT_NE(dialogs[0].hints.end(), dialogs[0].hints.find("x-lomiri-private-menu-model"));
+ 
+-- 
+2.51.2
+
diff --git a/pkgs/desktops/lomiri/services/lomiri-polkit-agent/default.nix b/pkgs/desktops/lomiri/services/lomiri-polkit-agent/default.nix
index 468d847f1469..daea4403b05b 100644
--- a/pkgs/desktops/lomiri/services/lomiri-polkit-agent/default.nix
+++ b/pkgs/desktops/lomiri/services/lomiri-polkit-agent/default.nix
@@ -27,6 +27,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-JKU2lm5wco9aC2cu3lgJ9OfGAzKQO/wQXFPEdb9Uz3Y=";
   };
 
+  patches = [
+    # Remove when https://gitlab.com/ubports/development/core/lomiri-polkit-agent/-/merge_requests/17 merged & in release
+    ./1001-Fix-compat-with-libnotify-0.8.8.patch
+  ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
