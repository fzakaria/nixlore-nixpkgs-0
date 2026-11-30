From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.distroav: 6.1.1 -> 6.2.2
Date: Mon, 30 Nov 2026 03:24:43 +0000
Message-ID: <595347.patch.c94841a61047@nixpkgs.nixlore.dev>
In-Reply-To: <595347@nixpkgs.nixlore.dev>
References: <595347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595347/commits/c94841a610471eec80daa53c7c2a843778352001
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../obs-studio/plugins/distroav/hardcode-ndi-path.patch  | 9 +++++++--
 .../video/obs-studio/plugins/distroav/package.nix        | 4 ++--
 2 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/distroav/hardcode-ndi-path.patch b/pkgs/applications/video/obs-studio/plugins/distroav/hardcode-ndi-path.patch
index 57ee66bff56e..f872ee73b9be 100644
--- a/pkgs/applications/video/obs-studio/plugins/distroav/hardcode-ndi-path.patch
+++ b/pkgs/applications/video/obs-studio/plugins/distroav/hardcode-ndi-path.patch
@@ -1,8 +1,8 @@
 diff --git a/src/plugin-main.cpp b/src/plugin-main.cpp
-index 43f0e28..5e393c6 100644
+index 44c742d..fa1c2ac 100644
 --- a/src/plugin-main.cpp
 +++ b/src/plugin-main.cpp
-@@ -412,14 +412,7 @@ const NDIlib_v5 *load_ndilib()
+@@ -553,19 +553,7 @@ const NDIlib_v6 *load_ndilib()
  	if (!temp_path.isEmpty()) {
  		locations << temp_path;
  	}
@@ -11,8 +11,13 @@ index 43f0e28..5e393c6 100644
 -	// https://github.com/DistroAV/DistroAV/blob/master/lib/ndi/NDI%20SDK%20Documentation.pdf
 -	// "6.1 LOCATING THE LIBRARY
 -	// ... the redistributable on MacOS is installed within `/usr/local/lib` ..."
+-	// Flatpak install will look for the NDI lib in /app/plugins/DistroAV/extra/lib
 -	locations << "/usr/lib";
+-	locations << "/usr/lib64";
 -	locations << "/usr/local/lib";
+-#if defined(Q_OS_LINUX)
+-	locations << "/app/plugins/DistroAV/extra/lib";
+-#endif
 -#endif
 +	locations << "@NDI@/lib";
  	auto lib_path = QString();
diff --git a/pkgs/applications/video/obs-studio/plugins/distroav/package.nix b/pkgs/applications/video/obs-studio/plugins/distroav/package.nix
index 062f8154ab06..cfb4392d63ce 100644
--- a/pkgs/applications/video/obs-studio/plugins/distroav/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/distroav/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation rec {
   pname = "distroav";
-  version = "6.1.1";
+  version = "6.2.2";
 
   nativeBuildInputs = [
     cmake
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
     owner = "DistroAV";
     repo = "DistroAV";
     tag = version;
-    hash = "sha256-nbXh6bjpiKbvuntZSnuTWWpmhfAcep7Krjjq8FvbENk=";
+    hash = "sha256-5lPIF4KBXx9zdDm5Z+JLcvBtqHzzXUwWjRCTwdmRjtg=";
   };
 
   # Modify plugin-main.cpp file to fix ndi libs path
