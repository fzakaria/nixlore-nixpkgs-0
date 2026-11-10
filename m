From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tui-journal: fix build with system sqlite
Date: Tue, 10 Nov 2026 01:53:10 +0000
Message-ID: <585848.patch.6618dbf93c41@nixpkgs.nixlore.dev>
In-Reply-To: <585848@nixpkgs.nixlore.dev>
References: <585848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585848/commits/6618dbf93c4192cafc95eb4c799197e269169ba7
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tui-journal/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/tu/tui-journal/package.nix b/pkgs/by-name/tu/tui-journal/package.nix
index b05e2c58f80d..65fc0d555bc5 100644
--- a/pkgs/by-name/tu/tui-journal/package.nix
+++ b/pkgs/by-name/tu/tui-journal/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   libgit2,
+  sqlite,
   zlib,
   versionCheckHook,
 }:
@@ -27,6 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     libgit2
+    sqlite
     zlib
   ];
 
