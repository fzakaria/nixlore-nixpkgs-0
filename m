From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sayonara: 1.10.0-stable1 -> 1.11.0-stable1
Date: Sat, 25 Apr 2026 00:04:23 +0000
Message-ID: <513234.patch.3e64451f3cc3@nixpkgs.nixlore.dev>
In-Reply-To: <513234@nixpkgs.nixlore.dev>
References: <513234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513234/commits/3e64451f3cc342e34d4e886f825c6de6285d4e24
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sayonara/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/sa/sayonara/package.nix b/pkgs/by-name/sa/sayonara/package.nix
index ac4043f3b686..87ba38c1cf00 100644
--- a/pkgs/by-name/sa/sayonara/package.nix
+++ b/pkgs/by-name/sa/sayonara/package.nix
@@ -24,21 +24,15 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "sayonara";
-  version = "1.10.0-stable1";
+  version = "1.11.0-stable1";
 
   src = fetchFromGitLab {
     owner = "luciocarreras";
     repo = "sayonara-player";
     tag = finalAttrs.version;
-    hash = "sha256-ZcuWe1dsLJS4/nLXSSKB7wzPU9COFyE4vPSwZIo0bgI=";
+    hash = "sha256-MvL5czJkvHNQkuoPtGq+q7fkJIX75IXmQCWmpgisqNI=";
   };
 
-  # error: no matching function for call to 'max'
-  postPatch = ''
-    substituteInPlace src/Components/Playlist/PlaylistModifiers.cpp \
-      --replace-fail "std::max" "std::max<MilliSeconds>"
-  '';
-
   nativeBuildInputs = [
     cmake
     ninja
