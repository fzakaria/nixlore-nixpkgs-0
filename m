From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] obs-scene-as-transition: move package to directory
Date: Sun, 22 Nov 2026 12:59:30 +0000
Message-ID: <591724.patch.c924facc9ecb@nixpkgs.nixlore.dev>
In-Reply-To: <591724@nixpkgs.nixlore.dev>
References: <591724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591724/commits/c924facc9ecbddbf5467002fad26ee0ce7a85978
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/obs-scene-as-transition.nix       | 34 -------------------
 .../obs-scene-as-transition/package.nix       | 34 +++++++++++++++++++
 2 files changed, 34 insertions(+), 34 deletions(-)
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-scene-as-transition.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-scene-as-transition/package.nix

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-scene-as-transition.nix b/pkgs/applications/video/obs-studio/plugins/obs-scene-as-transition.nix
deleted file mode 100644
index 70288d750863..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-scene-as-transition.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  obs-studio,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "obs-scene-as-transition";
-  version = "1.1.1";
-
-  src = fetchFromGitHub {
-    owner = "andilippi";
-    repo = "obs-scene-as-transition";
-    rev = "v${version}";
-    hash = "sha256-qeiJR68MqvhpzvY7yNnR6w77SvavlZTdbnGBWrd7iZM=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ obs-studio ];
-
-  postInstall = ''
-    rm -rf $out/obs-plugins $out/data
-  '';
-
-  meta = {
-    description = "OBS Studio plugin that will allow you to use a Scene as a transition";
-    homepage = "https://github.com/andilippi/obs-scene-as-transition";
-    maintainers = with lib.maintainers; [ flexiondotorg ];
-    license = lib.licenses.gpl2Plus;
-    inherit (obs-studio.meta) platforms;
-  };
-}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-scene-as-transition/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-scene-as-transition/package.nix
new file mode 100644
index 000000000000..70288d750863
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-scene-as-transition/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  obs-studio,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "obs-scene-as-transition";
+  version = "1.1.1";
+
+  src = fetchFromGitHub {
+    owner = "andilippi";
+    repo = "obs-scene-as-transition";
+    rev = "v${version}";
+    hash = "sha256-qeiJR68MqvhpzvY7yNnR6w77SvavlZTdbnGBWrd7iZM=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ obs-studio ];
+
+  postInstall = ''
+    rm -rf $out/obs-plugins $out/data
+  '';
+
+  meta = {
+    description = "OBS Studio plugin that will allow you to use a Scene as a transition";
+    homepage = "https://github.com/andilippi/obs-scene-as-transition";
+    maintainers = with lib.maintainers; [ flexiondotorg ];
+    license = lib.licenses.gpl2Plus;
+    inherit (obs-studio.meta) platforms;
+  };
+}
