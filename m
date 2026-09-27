From: =?utf-8?q?Th=C3=A9o_Bori?= <theobori@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] megabasterd: use function instead of a let block
Date: Sun, 27 Sep 2026 13:04:08 +0000
Message-ID: <567483.patch.7b132ab0c68e@nixpkgs.nixlore.dev>
In-Reply-To: <567483@nixpkgs.nixlore.dev>
References: <567483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567483/commits/7b132ab0c68e51a43e19027ba020a3d16e60ed02
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/megabasterd/package.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/me/megabasterd/package.nix b/pkgs/by-name/me/megabasterd/package.nix
index 605ff7c89e51..f655866bd680 100644
--- a/pkgs/by-name/me/megabasterd/package.nix
+++ b/pkgs/by-name/me/megabasterd/package.nix
@@ -5,17 +5,14 @@
   makeWrapper,
   maven,
 }:
-let
-  version = "8.60";
-in
-maven.buildMavenPackage {
+maven.buildMavenPackage (finalAttrs: {
   pname = "megabasterd";
-  inherit version;
+  version = "8.60";
 
   src = fetchFromGitHub {
     owner = "tonikelope";
     repo = "megabasterd";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-bSN7kNNqgWuEStXmGcz/IlKnkuE7VDZOIjAY0fVUGVQ=";
   };
 
@@ -26,7 +23,7 @@ maven.buildMavenPackage {
   installPhase = ''
     runHook preInstall
 
-    jar_filename=MegaBasterd-${version}-jar-with-dependencies.jar
+    jar_filename=MegaBasterd-${finalAttrs.version}-jar-with-dependencies.jar
 
     mkdir -p $out/bin $out/share/megabasterd
     install -Dm644 target/$jar_filename $out/share/megabasterd
@@ -45,4 +42,4 @@ maven.buildMavenPackage {
     maintainers = with lib.maintainers; [ theobori ];
     mainProgram = "megabasterd";
   };
-}
+})
