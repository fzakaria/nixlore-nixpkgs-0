From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lomiri.lomiri-polkit-agent: 0.3.2 -> 0.3.3
Date: Sun, 19 Apr 2026 10:08:31 +0000
Message-ID: <511339.patch.64f55bef8f52@nixpkgs.nixlore.dev>
In-Reply-To: <511339@nixpkgs.nixlore.dev>
References: <511339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511339/commits/64f55bef8f52ca69e7ee341ac41692680f0b3d66
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...1001-Fix-compat-with-libnotify-0.8.8.patch | 36 -------------------
 .../services/lomiri-polkit-agent/default.nix  |  9 ++---
 2 files changed, 2 insertions(+), 43 deletions(-)
 delete mode 100644 pkgs/desktops/lomiri/services/lomiri-polkit-agent/1001-Fix-compat-with-libnotify-0.8.8.patch

diff --git a/pkgs/desktops/lomiri/services/lomiri-polkit-agent/1001-Fix-compat-with-libnotify-0.8.8.patch b/pkgs/desktops/lomiri/services/lomiri-polkit-agent/1001-Fix-compat-with-libnotify-0.8.8.patch
deleted file mode 100644
index a741c5442cd0..000000000000
--- a/pkgs/desktops/lomiri/services/lomiri-polkit-agent/1001-Fix-compat-with-libnotify-0.8.8.patch
+++ /dev/null
@@ -1,36 +0,0 @@
-From df28165c0955ab963aeda41ffda86651115f4efb Mon Sep 17 00:00:00 2001
-From: OPNA2608 <opna2608@protonmail.com>
-Date: Tue, 24 Feb 2026 21:04:37 +0100
-Subject: [PATCH] tests/authentication-test.cpp: Fix compat with libnotify
- 0.8.8
-
----
- tests/authentication-test.cpp | 8 ++++++--
- 1 file changed, 6 insertions(+), 2 deletions(-)
-
-diff --git a/tests/authentication-test.cpp b/tests/authentication-test.cpp
-index 8c74867..2fee42d 100644
---- a/tests/authentication-test.cpp
-+++ b/tests/authentication-test.cpp
-@@ -245,12 +245,16 @@ TEST_F(AuthenticationTest, BasicRequest)
-     EXPECT_EQ("Cancel", dialogs[0].actions[3]);
- 
-     /* Hints */
--#if (NOTIFY_VERSION_MAJOR >= 0) && (NOTIFY_VERSION_MINOR >= 8)
-+#if NOTIFY_CHECK_VERSION(0, 8, 0)
-+#if NOTIFY_CHECK_VERSION(0, 8, 8)
-+    EXPECT_EQ(4, dialogs[0].hints.size());
-+#else
-     EXPECT_EQ(3, dialogs[0].hints.size());
-+#endif // NOTIFY_CHECK_VERSION(0, 8, 8)
-     EXPECT_NE(dialogs[0].hints.end(), dialogs[0].hints.find("sender-pid"));
- #else
-     EXPECT_EQ(2, dialogs[0].hints.size());
--#endif
-+#endif // NOTIFY_CHECK_VERSION(0, 8, 0)
-     EXPECT_NE(dialogs[0].hints.end(), dialogs[0].hints.find("x-lomiri-snap-decisions"));
-     EXPECT_NE(dialogs[0].hints.end(), dialogs[0].hints.find("x-lomiri-private-menu-model"));
- 
--- 
-2.51.2
-
diff --git a/pkgs/desktops/lomiri/services/lomiri-polkit-agent/default.nix b/pkgs/desktops/lomiri/services/lomiri-polkit-agent/default.nix
index daea4403b05b..8db2def5a1e4 100644
--- a/pkgs/desktops/lomiri/services/lomiri-polkit-agent/default.nix
+++ b/pkgs/desktops/lomiri/services/lomiri-polkit-agent/default.nix
@@ -18,20 +18,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lomiri-polkit-agent";
-  version = "0.3.2";
+  version = "0.3.3";
 
   src = fetchFromGitLab {
     owner = "ubports";
     repo = "development/core/lomiri-polkit-agent";
     tag = finalAttrs.version;
-    hash = "sha256-JKU2lm5wco9aC2cu3lgJ9OfGAzKQO/wQXFPEdb9Uz3Y=";
+    hash = "sha256-e7aPQ0c5uDz69D2RTWGodRKfPi2vBZbHk6ua4YLbC0s=";
   };
 
-  patches = [
-    # Remove when https://gitlab.com/ubports/development/core/lomiri-polkit-agent/-/merge_requests/17 merged & in release
-    ./1001-Fix-compat-with-libnotify-0.8.8.patch
-  ];
-
   strictDeps = true;
 
   nativeBuildInputs = [
