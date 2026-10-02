From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gdbuspp: fix build with C++20
Date: Fri, 02 Oct 2026 07:56:40 +0000
Message-ID: <569341.patch.9be9bf4874bb@nixpkgs.nixlore.dev>
In-Reply-To: <569341@nixpkgs.nixlore.dev>
References: <569341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569341/commits/9be9bf4874bba71a7f09c8b89b51210e04c64dc8
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport the upstream fix for C++20 compiler complaints until it is included in a release.

Assisted-by: OpenCode (GPT 5.6 Terra)
Co-authored-by: whispers <whispersofthedawn@duck.com>
---
 pkgs/by-name/gd/gdbuspp/package.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gd/gdbuspp/package.nix b/pkgs/by-name/gd/gdbuspp/package.nix
index 3e6a559e31d6..1146701595aa 100644
--- a/pkgs/by-name/gd/gdbuspp/package.nix
+++ b/pkgs/by-name/gd/gdbuspp/package.nix
@@ -2,13 +2,13 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   meson,
   ninja,
   glib,
   pkg-config,
   nix-update-script,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "gdbuspp";
   version = "3";
@@ -19,6 +19,20 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-LwEUNBQ7BUyoTm8tBgE4hwL7AbimCY/grQus8lWSI/M=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      # Require C++20 for abseil-cpp 202608.
+      url = "https://github.com/OpenVPN/gdbuspp/commit/7462325fb03d318658eaa9fecfc34f46cc5705fc.patch?full_index=1";
+      hash = "sha256-gO2wi20CGb83TgIz/tJTJFcaVPasQStJzY/ICzGWWZw=";
+    })
+  ];
+
+  # The upstream patch's proxy.cpp hunk has context from post-v3 refactors.
+  patchFlags = [
+    "-p1"
+    "--fuzz=2"
+  ];
+
   postPatch = ''
     patchShebangs --build ./scripts/get-git-ref
   '';
