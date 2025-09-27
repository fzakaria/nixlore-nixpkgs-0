From: "Braian A. Diez" <bdiez19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exploitdb: fix nix/store path warning
Date: Sat, 27 Sep 2025 03:30:04 +0000
Message-ID: <446526.patch.57656dad044f@nixpkgs.nixlore.dev>
In-Reply-To: <446526@nixpkgs.nixlore.dev>
References: <446526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446526/commits/57656dad044fc2f65ef500c39ef10f21781e5f5f
X-GitHub-Login: linuxmobile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exploitdb/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ex/exploitdb/package.nix b/pkgs/by-name/ex/exploitdb/package.nix
index 135dea9f4a95..36496b0a25e0 100644
--- a/pkgs/by-name/ex/exploitdb/package.nix
+++ b/pkgs/by-name/ex/exploitdb/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitLab,
   makeWrapper,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "exploitdb";
   version = "2025-09-18";
@@ -22,6 +21,11 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
     mkdir -p $out/bin $out/share
     cp --recursive . $out/share/exploitdb
+
+    substituteInPlace $out/share/exploitdb/.searchsploit_rc \
+      --replace-fail 'path_array+=("/opt/exploitdb")' 'path_array+=("'$out'/share/exploitdb")' \
+      --replace-fail 'path_array+=("/opt/exploitdb-papers")' 'path_array+=("'$out'/share/exploitdb")'
+
     makeWrapper $out/share/exploitdb/searchsploit $out/bin/searchsploit
     runHook postInstall
   '';
