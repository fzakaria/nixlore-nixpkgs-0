From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxqt.lxqt-config: fix build with libkscreen 6.8
Date: Fri, 23 Oct 2026 13:48:12 +0000
Message-ID: <577875.patch.4468354b77f8@nixpkgs.nixlore.dev>
In-Reply-To: <577875@nixpkgs.nixlore.dev>
References: <577875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577875/commits/4468354b77f8b9edc93df4f644758b699ab9cf20
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fetch an upstream patch that adds the missing KScreen/Screen
includes, fixing compilation with recent libkscreen versions.

The patch can be removed when updating lxqt-config to a
release containing upstream commit 8efdae2.
---
 pkgs/desktops/lxqt/lxqt-config/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/desktops/lxqt/lxqt-config/default.nix b/pkgs/desktops/lxqt/lxqt-config/default.nix
index a0fe994122f4..ab6f93945ea9 100644
--- a/pkgs/desktops/lxqt/lxqt-config/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-config/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   cmake,
   glib,
   kwindowsystem,
@@ -37,6 +38,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-BG3+/QZkqCZp7kdaHgiruOMq506l8+9KKNq+IUgoTPw=";
   };
 
+  # Remove when updating to a release containing upstream commit 8efdae2.
+  patches = [
+    (fetchpatch2 {
+      name = "fix-kscreen-build.patch";
+      url = "https://github.com/lxqt/lxqt-config/commit/8efdae223bbea13a653d66a1bca6004df77d7033.patch?full_index=1";
+      hash = "sha256-VJ4uZme4j49VKIyr87NX9z0enJwVdoK1dpXsuIFQ5jo=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
