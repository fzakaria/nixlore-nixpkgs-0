From: "Brenton Simpson" <appsforartists@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] balatro: use substituteInPlace for withLinuxPatch
Date: Sat, 07 Feb 2026 06:31:55 +0000
Message-ID: <487860.patch.49e2946b62e6@nixpkgs.nixlore.dev>
In-Reply-To: <487860@nixpkgs.nixlore.dev>
References: <487860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487860/commits/49e2946b62e6a210822c40572b779b35e732c066
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous patch relied on git, which meant it only worked on one
specific version of the game.  Moreover, it curtailed the ability to
make the patch more dynamic in the future.

This accomplishes the same, but is more forgiving to updates/alternate
editions.
---
 pkgs/by-name/ba/balatro/globals.patch | 15 ---------------
 pkgs/by-name/ba/balatro/package.nix   | 19 ++++++++++++++++++-
 2 files changed, 18 insertions(+), 16 deletions(-)
 delete mode 100644 pkgs/by-name/ba/balatro/globals.patch

diff --git a/pkgs/by-name/ba/balatro/globals.patch b/pkgs/by-name/ba/balatro/globals.patch
deleted file mode 100644
index b896a1deb61a..000000000000
--- a/pkgs/by-name/ba/balatro/globals.patch
+++ /dev/null
@@ -1,15 +0,0 @@
---- result/share/balatro/globals.lua    1970-01-01 01:00:01.000000000 +0100
-+++ result/share/balatro/globals.lua    1970-01-01 01:00:01.000000000 +0100
-@@ -56,6 +56,12 @@ function Game:set_globals()
-         self.F_CRASH_REPORTS = false
-     end
- 
-+    if love.system.getOS() == 'Linux' then
-+        self.F_SAVE_TIMER = 5
-+        self.F_DISCORD = true
-+        self.F_ENGLISH_ONLY = false
-+    end
-+
-     if love.system.getOS() == 'Nintendo Switch' then
-         self.F_HIDE_BETA_LANGS = true
-         self.F_BASIC_CREDITS = true
diff --git a/pkgs/by-name/ba/balatro/package.nix b/pkgs/by-name/ba/balatro/package.nix
index 9cb86751ae16..4a06a2a1a5ae 100644
--- a/pkgs/by-name/ba/balatro/package.nix
+++ b/pkgs/by-name/ba/balatro/package.nix
@@ -69,7 +69,24 @@ stdenv.mkDerivation (finalAttrs: {
 
     tmpdir=$(mktemp -d)
     7z x ${finalAttrs.src} -o$tmpdir -y
-    ${if withLinuxPatch then "patch $tmpdir/globals.lua -i ${./globals.patch}" else ""}
+
+    ${
+      let
+        patchMarker = "if love.system.getOS() == 'Nintendo Switch' then";
+      in
+      lib.optionalString withLinuxPatch ''
+        substituteInPlace "$tmpdir/globals.lua" --replace-fail \
+          "${patchMarker}" \
+          "if love.system.getOS() == 'Linux' then
+            self.F_SAVE_TIMER = 5
+            self.F_DISCORD = true
+            self.F_ENGLISH_ONLY = false
+        end
+
+        ${patchMarker}"
+      ''
+    }
+
     patchedExe=$(mktemp -u).zip
     7z a $patchedExe $tmpdir/*
 
