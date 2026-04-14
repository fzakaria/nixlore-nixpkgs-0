From: "Peter Collingbourne" <peter@pcc.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elfutils: always depend on pkg-config
Date: Tue, 14 Apr 2026 07:54:00 +0000
Message-ID: <509848.patch.c7fcbdc5445a@nixpkgs.nixlore.dev>
In-Reply-To: <509848@nixpkgs.nixlore.dev>
References: <509848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509848/commits/c7fcbdc5445a2b73cd2f90319e086733617d2d6a
X-GitHub-Login: pcc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This elfutils commit:
https://github.com/roolebo/elfutils/commit/30b5592a34a69b43018763428a0bfbe29d91ab68
moved the pkg-config check to the top level, causing the build to fail
with debuginfod disabled. Fix it by making our pkg-config depdendency
unconditional.
---
 pkgs/by-name/el/elfutils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/el/elfutils/package.nix b/pkgs/by-name/el/elfutils/package.nix
index af61f576933c..d56511853384 100644
--- a/pkgs/by-name/el/elfutils/package.nix
+++ b/pkgs/by-name/el/elfutils/package.nix
@@ -87,8 +87,8 @@ stdenv.mkDerivation (finalAttrs: {
     flex
     gettext
     bzip2
-  ]
-  ++ lib.optional enableDebuginfod pkg-config;
+    pkg-config
+  ];
   buildInputs = [
     zlib
     zstd
