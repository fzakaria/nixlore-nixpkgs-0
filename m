From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] onedrive: reorder inputs according to category and ABC
Date: Sun, 28 Sep 2025 16:50:27 +0000
Message-ID: <446941.patch.e95300b4c3c7@nixpkgs.nixlore.dev>
In-Reply-To: <446941@nixpkgs.nixlore.dev>
References: <446941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446941/commits/e95300b4c3c7823da43634190136f2dabde21d33
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5c9a869119c0063fb90499001d8db703afde8177)
---
 pkgs/by-name/on/onedrive/package.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/on/onedrive/package.nix b/pkgs/by-name/on/onedrive/package.nix
index 6b62cea24c5a..d8c0959b8e8f 100644
--- a/pkgs/by-name/on/onedrive/package.nix
+++ b/pkgs/by-name/on/onedrive/package.nix
@@ -1,18 +1,23 @@
 {
   lib,
-  autoreconfHook,
-  coreutils,
-  curl,
+  stdenv,
   fetchFromGitHub,
+
+  # native
+  autoreconfHook,
   installShellFiles,
   ldc,
-  libnotify,
   pkg-config,
-  sqlite,
-  stdenv,
+
+  # host
+  coreutils,
+  curl,
   dbus,
+  libnotify,
+  sqlite,
   systemd,
   testers,
+
   # Boolean flags
   withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
 }:
