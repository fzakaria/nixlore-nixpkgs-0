From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] allegro5: enable strictDeps, updateScript
Date: Tue, 07 Oct 2025 02:14:05 +0000
Message-ID: <449324.patch.4989b54b6c15@nixpkgs.nixlore.dev>
In-Reply-To: <449324@nixpkgs.nixlore.dev>
References: <449324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449324/commits/4989b54b6c15ad889777759cf7f40afcd8ab5e4f
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/allegro/5.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/allegro/5.nix b/pkgs/development/libraries/allegro/5.nix
index 723491b6d066..1ccea817f083 100644
--- a/pkgs/development/libraries/allegro/5.nix
+++ b/pkgs/development/libraries/allegro/5.nix
@@ -8,6 +8,7 @@
   fixDarwinDylibNames,
   flac,
   freetype,
+  gitUpdater,
   gtk3,
   libGL,
   libGLU,
@@ -56,7 +57,7 @@ stdenv.mkDerivation rec {
 
   patches = [
     (fetchpatch2 {
-      name = "Bump CMake minimum version to 3.5";
+      name = "Bump-CMake-minimum-version-to-3.5";
       url = "https://github.com/liballeg/allegro5/commit/6e93fcaabaafd81701f4cd1b74f4b69dd598bc9b.patch?full_index=1";
       hash = "sha256-IEnn66bS2m6MVFCNf341yLtd7jTl2gflL5EFJFmbEt4=";
     })
@@ -126,6 +127,10 @@ stdenv.mkDerivation rec {
     "dev"
   ];
 
+  strictDeps = true;
+
+  passthru.updateScript = gitUpdater { };
+
   meta = with lib; {
     description = "Game programming library";
     homepage = "https://liballeg.org/";
