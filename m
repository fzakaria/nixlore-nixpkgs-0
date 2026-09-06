From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] weylus: migrate to typescript 7
Date: Sun, 06 Sep 2026 18:08:18 +0000
Message-ID: <560625.patch.a52e804135f1@nixpkgs.nixlore.dev>
In-Reply-To: <560625@nixpkgs.nixlore.dev>
References: <560625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560625/commits/a52e804135f15d17cbf912c4287063bbcb7ee7fd
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weylus/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/we/weylus/package.nix b/pkgs/by-name/we/weylus/package.nix
index 7a4e071633a4..d20eed119ece 100644
--- a/pkgs/by-name/we/weylus/package.nix
+++ b/pkgs/by-name/we/weylus/package.nix
@@ -28,7 +28,8 @@
   git,
   autoconf,
   libtool,
-  typescript_5,
+  yq-go,
+  typescript_7,
   wayland,
   libxkbcommon,
   unstableGitUpdater,
@@ -45,6 +46,10 @@ rustPlatform.buildRustPackage {
     hash = "sha256-dHdgWrygSXqKf9fpYRVDj+Ql97Or/kjBfN/mECy2ipc=";
   };
 
+  postPatch = ''
+    yq -i '.compilerOptions += {"strict": false, "rootDir": "ts"}' tsconfig.json
+  '';
+
   buildInputs = [
     ffmpeg
     x264
@@ -73,7 +78,8 @@ rustPlatform.buildRustPackage {
   nativeBuildInputs = [
     cmake
     git
-    typescript_5
+    yq-go
+    typescript_7
     makeWrapper
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
