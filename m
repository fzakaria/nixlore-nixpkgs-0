From: "Dennis Bogers" <d.bogers@korsit.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] rtorrent: fix version hash mismatch and modernize package
Date: Thu, 31 Jul 2025 12:06:02 +0000
Message-ID: <429827.patch.f432d7fea7ec@nixpkgs.nixlore.dev>
In-Reply-To: <429827@nixpkgs.nixlore.dev>
References: <429827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429827/commits/f432d7fea7ecf184c1b0d2152deacf860e1f67c2
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backports finalAttrs pattern from master (700a1e18eb0d) while keeping
version at 0.15.1 for stable branch. This fixes the issue where the
package declared version 0.15.1 but used a commit hash pointing to
v0.15.0, causing the binary to report the wrong version.

Changes:
- Use v${finalAttrs.version} instead of hardcoded commit hash
- Switch to modern finalAttrs pattern
- Remove autoconf-archive dependency (no longer needed)
- Ensures rtorrent binary correctly reports version 0.15.1

Note: Lua support options from newer versions were not backported
as rtorrent 0.15.1 lacks --with-lua configure support.
---
 pkgs/by-name/rt/rtorrent/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/rt/rtorrent/package.nix b/pkgs/by-name/rt/rtorrent/package.nix
index d2a892bde048..e3193c3374d9 100644
--- a/pkgs/by-name/rt/rtorrent/package.nix
+++ b/pkgs/by-name/rt/rtorrent/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  autoconf-archive,
   autoreconfHook,
   cppunit,
   curl,
@@ -17,15 +16,15 @@
   gitUpdater,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "rakshasa-rtorrent";
   version = "0.15.1";
 
   src = fetchFromGitHub {
     owner = "rakshasa";
     repo = "rtorrent";
-    rev = "68fdb86c723a0ae67ebaffec416af99fec41dcbc";
-    hash = "sha256-/GWC28LsY7GcUH+SBzi01sOWVfA1lyM0r9OdUDTYbT8=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-5ewAeoHvKcZ+5HTMlXLTu63JE3plKATvZToFEDZ9vOs=";
   };
 
   outputs = [
@@ -38,7 +37,6 @@ stdenv.mkDerivation {
   };
 
   nativeBuildInputs = [
-    autoconf-archive
     autoreconfHook
     installShellFiles
     pkg-config
@@ -85,4 +83,4 @@ stdenv.mkDerivation {
     platforms = lib.platforms.unix;
     mainProgram = "rtorrent";
   };
-}
+})
