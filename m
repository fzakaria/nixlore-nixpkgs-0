From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] netgen: fix UB in Archive::operator&
Date: Tue, 27 Jan 2026 00:05:14 +0000
Message-ID: <484225.patch.8ac458ade047@nixpkgs.nixlore.dev>
In-Reply-To: <484225@nixpkgs.nixlore.dev>
References: <484225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484225/commits/8ac458ade0475da86f62848f72f0472b50d8ce1c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e1d94b474d82412240b890b1e05ae3a6e121af43)
---
 pkgs/by-name/ne/netgen/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ne/netgen/package.nix b/pkgs/by-name/ne/netgen/package.nix
index babe467c9ccd..650999f4f8e1 100644
--- a/pkgs/by-name/ne/netgen/package.nix
+++ b/pkgs/by-name/ne/netgen/package.nix
@@ -79,6 +79,10 @@ stdenv.mkDerivation (finalAttrs: {
 
     substituteInPlace ng/Togl2.1/CMakeLists.txt \
       --replace-fail "/usr/bin/gcc" "$CC"
+
+    # Fix UB when size == 0, otherwise test_archive will fail when hardening enable glibcxxassertions
+    substituteInPlace libsrc/core/archive.hpp \
+      --replace-fail "Do(&v[0], size);" "Do(v.data(), size);"
   ''
   + lib.optionalString (!stdenv.hostPlatform.isx86_64) ''
     # mesh generation differs on x86_64 and aarch64 platform
