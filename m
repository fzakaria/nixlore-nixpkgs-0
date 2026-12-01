From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] higan: fix update script
Date: Tue, 01 Dec 2026 10:03:11 +0000
Message-ID: <596039.patch.f4cf23971b41@nixpkgs.nixlore.dev>
In-Reply-To: <596039@nixpkgs.nixlore.dev>
References: <596039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596039/commits/f4cf23971b411c2b26f48cb454e458644a2d1615
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/hi/higan/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/higan/package.nix b/pkgs/by-name/hi/higan/package.nix
index 4728999cef20..04f940a5d658 100644
--- a/pkgs/by-name/hi/higan/package.nix
+++ b/pkgs/by-name/hi/higan/package.nix
@@ -23,7 +23,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "higan";
-  version = "115-unstable-2025-08-30";
+  version = "115-unstable-2025-09-02";
 
   src = fetchFromGitHub {
     owner = "higan-emu";
@@ -164,7 +164,11 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = unstableGitUpdater { };
+  passthru.updateScript = unstableGitUpdater {
+    # skip the rolling "nightly" tag
+    tagFormat = "v*";
+    tagPrefix = "v";
+  };
 
   meta = {
     homepage = "https://github.com/higan-emu/higan";
