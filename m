From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eddie: 2.26.2 -> 2.27.3
Date: Sun, 06 Dec 2026 01:00:00 +0000
Message-ID: <598150.patch.b7b27f0a3286@nixpkgs.nixlore.dev>
In-Reply-To: <598150@nixpkgs.nixlore.dev>
References: <598150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598150/commits/b7b27f0a328640818084658c8c4df81c5f61d0a2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AirVPN/Eddie/compare/v2.26.2...2.27.3

Signed-off-by: Ryan Omasta <git@ryand.ca>
(cherry picked from commit ec929d363ae587313be00eb27458ea5019febc81)
---
 .../eddie/dont-set-rpath-in-eddie-tray.patch  | 24 -------------------
 pkgs/by-name/ed/eddie/package.nix             | 12 ++++------
 .../eddie/remove-impure-integrity-check.patch | 20 ----------------
 3 files changed, 4 insertions(+), 52 deletions(-)
 delete mode 100644 pkgs/by-name/ed/eddie/dont-set-rpath-in-eddie-tray.patch
 delete mode 100644 pkgs/by-name/ed/eddie/remove-impure-integrity-check.patch

diff --git a/pkgs/by-name/ed/eddie/dont-set-rpath-in-eddie-tray.patch b/pkgs/by-name/ed/eddie/dont-set-rpath-in-eddie-tray.patch
deleted file mode 100644
index fc545232ab6a..000000000000
--- a/pkgs/by-name/ed/eddie/dont-set-rpath-in-eddie-tray.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-From 7e7d03d09990cf8e17091572258f12b77a661d74 Mon Sep 17 00:00:00 2001
-From: Pavel Sobolev <contact@paveloom.dev>
-Date: Fri, 6 Dec 2024 22:42:40 +0300
-Subject: [PATCH 2/2] Don't set `RPATH` in `eddie-tray`.
-
----
- src/App.Forms.Linux.Tray/build.sh | 1 -
- 1 file changed, 1 deletion(-)
-
-diff --git a/src/App.Forms.Linux.Tray/build.sh b/src/App.Forms.Linux.Tray/build.sh
-index 771b2c7..bc1093c 100755
---- a/src/App.Forms.Linux.Tray/build.sh
-+++ b/src/App.Forms.Linux.Tray/build.sh
-@@ -35,7 +35,6 @@ g++ "$BASEPATH/main.cpp" -fPIC -o "$BASEPATH/bin/eddie-tray" `pkg-config --cflag
- 
- strip -S --strip-unneeded "$BASEPATH/bin/eddie-tray" 
- chmod a+x "$BASEPATH/bin/eddie-tray"
--patchelf --set-rpath '$ORIGIN' "$BASEPATH/bin/eddie-tray"
- 
- echo "Building eddie-tray - Done"
- exit 0
--- 
-2.47.0
-
diff --git a/pkgs/by-name/ed/eddie/package.nix b/pkgs/by-name/ed/eddie/package.nix
index f4ad11d0d898..f234d7e07872 100644
--- a/pkgs/by-name/ed/eddie/package.nix
+++ b/pkgs/by-name/ed/eddie/package.nix
@@ -29,20 +29,16 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "eddie";
-  version = "2.26.2";
+  version = "2.27.3";
 
   src = fetchFromGitHub {
     owner = "AirVPN";
     repo = "Eddie";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-G3geXoZAd8gf6HnKboadDL/QLlO9d4fd0rNEnViobhY=";
+    tag = finalAttrs.version;
+    hash = "sha256-RaN4+UeBb5GtupbB8giTk15wwbK8RFydjs/U48+pASY=";
   };
 
-  patches = [
-    ./dont-set-rpath-in-eddie-tray.patch
-    ./remove-the-postbuild-from-the-project-file.patch
-    ./remove-impure-integrity-check.patch
-  ];
+  patches = [ ./remove-the-postbuild-from-the-project-file.patch ];
 
   projectFile = [ "src/App.CLI.Linux/App.CLI.Linux.net10.csproj" ];
   nugetDeps = ./deps.json;
diff --git a/pkgs/by-name/ed/eddie/remove-impure-integrity-check.patch b/pkgs/by-name/ed/eddie/remove-impure-integrity-check.patch
deleted file mode 100644
index b97b0b1beea8..000000000000
--- a/pkgs/by-name/ed/eddie/remove-impure-integrity-check.patch
+++ /dev/null
@@ -1,20 +0,0 @@
-diff --git a/src/Lib.CLI.Elevated/src/ibase.cpp b/src/Lib.CLI.Elevated/src/ibase.cpp
-index 3f002048cf..c1814cd2af 100644
---- a/src/Lib.CLI.Elevated/src/ibase.cpp
-+++ b/src/Lib.CLI.Elevated/src/ibase.cpp
-@@ -427,15 +427,6 @@
- 						if (clientProcessId != GetSpotClientPid())
- 							ThrowException("Client not allowed: Spot mode, client PID mismatch");
- 					}
--
--#if defined(Debug) || defined(_DEBUG)
--#else
--					if (true)
--					{
--						if (IntegrityCheckFileKnown(clientProcessPath) == false)
--							ThrowException("Client not allowed: Integrity check failed ");
--					}
--#endif
- 				}
- 
- 				ReplyPID(GetCurrentProcessId());
