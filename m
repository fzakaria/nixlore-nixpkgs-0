From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vlc: split outputs
Date: Sun, 28 Jun 2026 22:00:03 +0000
Message-ID: <536460.patch.4f51698db982@nixpkgs.nixlore.dev>
In-Reply-To: <536460@nixpkgs.nixlore.dev>
References: <536460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536460/commits/4f51698db982cac95bc7254b4aec0423698c1239
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

output size changes:
- out: 70360K -> 68960K
- dev: 0 -> 1152K
- doc: 0 -> 252K
- man: 0 -> 8K
---
 pkgs/by-name/vl/vlc/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/vl/vlc/package.nix b/pkgs/by-name/vl/vlc/package.nix
index 53ed887c4836..9924f98000ee 100644
--- a/pkgs/by-name/vl/vlc/package.nix
+++ b/pkgs/by-name/vl/vlc/package.nix
@@ -223,6 +223,13 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
   __structuredAttrs = true;
 
+  outputs = [
+    "out"
+    "dev"
+    "doc"
+    "man"
+  ];
+
   env = {
     # vlc searches for c11-gcc, c11, c99-gcc, c99, which don't exist and would be wrong for cross compilation anyway.
     BUILDCC = lib.getExe pkgsBuildBuild.stdenv.cc;
