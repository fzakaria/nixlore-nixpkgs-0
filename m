From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] navidrome: 0.57.0 -> 0.58.0
Date: Tue, 29 Jul 2025 06:39:02 +0000
Message-ID: <429280.patch.88d645ceb544@nixpkgs.nixlore.dev>
In-Reply-To: <429280@nixpkgs.nixlore.dev>
References: <429280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429280/commits/88d645ceb544f53b8b1142294d74aad171d2c1ca
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/navidrome/navidrome/releases/tag/v0.58.0
---
 doc/release-notes/rl-2511.section.md          |  4 +++
 ...n-sh-as-mock_mpv.sh-interpreter-4301.patch | 28 -------------------
 pkgs/by-name/na/navidrome/package.nix         | 11 ++------
 3 files changed, 7 insertions(+), 36 deletions(-)
 delete mode 100644 pkgs/by-name/na/navidrome/0001-test-fix-Use-bin-sh-as-mock_mpv.sh-interpreter-4301.patch

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index 56f7b45ace74..b39bee2ba261 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -37,6 +37,10 @@
 
 - The `archipelago-minecraft` package was removed, as upstream no longer provides support for the Minecraft APWorld.
 
+- `navidrome` 0.58.0 introduces [multi-library support](https://www.navidrome.org/docs/usage/multi-library/)
+    and backwards incompatible database migrations. Ensure backups are valid and run a Full Scan after
+    starting the new version.
+
 - `tooling-language-server` has been renamed to `deputy` (both the package and binary), following the rename of the upstream project.
 
 - `webfontkitgenerator` has been renamed to `webfont-bundler`, following the rename of the upstream project.
diff --git a/pkgs/by-name/na/navidrome/0001-test-fix-Use-bin-sh-as-mock_mpv.sh-interpreter-4301.patch b/pkgs/by-name/na/navidrome/0001-test-fix-Use-bin-sh-as-mock_mpv.sh-interpreter-4301.patch
deleted file mode 100644
index dc56ceb55313..000000000000
--- a/pkgs/by-name/na/navidrome/0001-test-fix-Use-bin-sh-as-mock_mpv.sh-interpreter-4301.patch
+++ /dev/null
@@ -1,28 +0,0 @@
-From 1a260f75baabc304ea398aa67d203dd9aee11525 Mon Sep 17 00:00:00 2001
-From: Chris Moultrie <821688+tebriel@users.noreply.github.com>
-Date: Wed, 2 Jul 2025 21:12:22 -0400
-Subject: [PATCH] test(fix): Use /bin/sh as mock_mpv.sh interpreter - 4301
-
-Not all systems have bash at `/bin/bash`. `/bin/sh` is POSIX and should
-be present on all systems making this much more portable. No bash
-features are currently used in the script so this change should be safe.
----
- core/playback/mpv/mpv_test.go | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/core/playback/mpv/mpv_test.go b/core/playback/mpv/mpv_test.go
-index 08432bef..20c02501 100644
---- a/core/playback/mpv/mpv_test.go
-+++ b/core/playback/mpv/mpv_test.go
-@@ -372,7 +372,7 @@ goto loop
- `
- 	} else {
- 		scriptExt = ".sh"
--		scriptContent = `#!/bin/bash
-+		scriptContent = `#!/bin/sh
- echo "$0"
- for arg in "$@"; do
-     echo "$arg"
--- 
-2.49.0
-
diff --git a/pkgs/by-name/na/navidrome/package.nix b/pkgs/by-name/na/navidrome/package.nix
index ecbfc745cfcb..6bae6309068d 100644
--- a/pkgs/by-name/na/navidrome/package.nix
+++ b/pkgs/by-name/na/navidrome/package.nix
@@ -18,16 +18,16 @@
 
 buildGo124Module rec {
   pname = "navidrome";
-  version = "0.57.0";
+  version = "0.58.0";
 
   src = fetchFromGitHub {
     owner = "navidrome";
     repo = "navidrome";
     rev = "v${version}";
-    hash = "sha256-KTgh+dA2YYPyNdGr2kYEUlYeRwNnEcSQlpQ7ZTbAjP0=";
+    hash = "sha256-MwFACp2RKXz6zTzjknC5nKzaTEG1NWtvYggRZRiX5t0=";
   };
 
-  vendorHash = "sha256-/WeEimHCEQbTbCZ+4kXVJdHAa9PJEk1bG1d2j3V9JKM=";
+  vendorHash = "sha256-CrZqVhvDYemnaCuveOXySqHZhW+nrgzdxaiJRuZfSaI=";
 
   npmRoot = "ui";
 
@@ -65,11 +65,6 @@ buildGo124Module rec {
     patchShebangs ui/bin/update-workbox.sh
   '';
 
-  patches = [
-    # Until https://github.com/navidrome/navidrome/pull/4302 is released
-    ./0001-test-fix-Use-bin-sh-as-mock_mpv.sh-interpreter-4301.patch
-  ];
-
   preBuild = ''
     make buildjs
   '';
