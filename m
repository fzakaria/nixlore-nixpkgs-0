From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cutter: fix build with Qt 6.12
Date: Tue, 17 Nov 2026 23:23:02 +0000
Message-ID: <589680.patch.5de16a67f653@nixpkgs.nixlore.dev>
In-Reply-To: <589680@nixpkgs.nixlore.dev>
References: <589680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589680/commits/5de16a67f6532435e7bb79394037d3dbdb6dde4f
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/cu/cutter/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/cu/cutter/package.nix b/pkgs/by-name/cu/cutter/package.nix
index db945a8ba885..eb05f732b7a2 100644
--- a/pkgs/by-name/cu/cutter/package.nix
+++ b/pkgs/by-name/cu/cutter/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  fetchpatch2,
   stdenv,
   # for passthru.plugins
   pkgs,
@@ -28,6 +29,15 @@ let
       fetchSubmodules = true;
     };
 
+    patches = [
+      # Fix uic rejecting AddressableItemList<> with Qt 6.12
+      # https://github.com/rizinorg/cutter/pull/3670
+      (fetchpatch2 {
+        url = "https://github.com/rizinorg/cutter/commit/bfb65782c0b3e4df4e2f0e4f5284c51848bb8358.patch?full_index=1";
+        hash = "sha256-JiJdsleg+tJrRMMQA6EEGM354HCb+dQDeImfr/MYUpc=";
+      })
+    ];
+
     nativeBuildInputs = [
       cmake
       pkg-config
