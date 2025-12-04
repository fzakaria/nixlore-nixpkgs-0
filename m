From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpd-sima: migrate to by-name
Date: Thu, 04 Dec 2025 00:03:09 +0000
Message-ID: <467652.patch.ee347698c771@nixpkgs.nixlore.dev>
In-Reply-To: <467652@nixpkgs.nixlore.dev>
References: <467652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467652/commits/ee347698c77175a2bc50f9d3448193037a16b2e7
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpd-sima/package.nix  | 53 +++++++++++++++++++++++++++
 pkgs/tools/audio/mpd-sima/default.nix | 52 --------------------------
 pkgs/top-level/all-packages.nix       |  2 -
 3 files changed, 53 insertions(+), 54 deletions(-)
 create mode 100644 pkgs/by-name/mp/mpd-sima/package.nix
 delete mode 100644 pkgs/tools/audio/mpd-sima/default.nix

diff --git a/pkgs/by-name/mp/mpd-sima/package.nix b/pkgs/by-name/mp/mpd-sima/package.nix
new file mode 100644
index 000000000000..d123630b72e0
--- /dev/null
+++ b/pkgs/by-name/mp/mpd-sima/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  fetchFromGitLab,
+  python3Packages,
+  sphinxHook,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "mpd-sima";
+  version = "0.18.2";
+
+  src = fetchFromGitLab {
+    owner = "kaliko";
+    repo = "sima";
+    rev = version;
+    hash = "sha256-lMvM1EqS1govhv4B2hJzIg5DFQYgEr4yJJtgOQxnVlY=";
+  };
+
+  format = "setuptools";
+
+  postPatch = ''
+    sed -i '/intersphinx/d' doc/source/conf.py
+  '';
+
+  nativeBuildInputs = [
+    sphinxHook
+  ];
+
+  sphinxBuilders = [ "man" ];
+
+  dependencies = with python3Packages; [
+    requests
+    python-musicpd
+  ];
+
+  doCheck = true;
+
+  preCheck = ''
+    export HOME="$(mktemp -d)"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Autoqueuing mpd client";
+    homepage = "https://kaliko.me/mpd-sima/";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ apfelkuchen6 ];
+    mainProgram = "mpd-sima";
+  };
+}
diff --git a/pkgs/tools/audio/mpd-sima/default.nix b/pkgs/tools/audio/mpd-sima/default.nix
deleted file mode 100644
index 00aee5bbd83e..000000000000
--- a/pkgs/tools/audio/mpd-sima/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchFromGitLab,
-  python-musicpd,
-  requests,
-  sphinxHook,
-}:
-
-buildPythonApplication rec {
-  pname = "mpd-sima";
-  version = "0.18.2";
-
-  src = fetchFromGitLab {
-    owner = "kaliko";
-    repo = "sima";
-    rev = version;
-    hash = "sha256-lMvM1EqS1govhv4B2hJzIg5DFQYgEr4yJJtgOQxnVlY=";
-  };
-
-  format = "setuptools";
-
-  postPatch = ''
-    sed -i '/intersphinx/d' doc/source/conf.py
-  '';
-
-  nativeBuildInputs = [
-    sphinxHook
-  ];
-
-  sphinxBuilders = [ "man" ];
-
-  propagatedBuildInputs = [
-    requests
-    python-musicpd
-  ];
-
-  doCheck = true;
-
-  preCheck = ''
-    export HOME="$(mktemp -d)"
-  '';
-
-  meta = with lib; {
-    description = "Autoqueuing mpd client";
-    homepage = "https://kaliko.me/mpd-sima/";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-    maintainers = with lib.maintainers; [ apfelkuchen6 ];
-    mainProgram = "mpd-sima";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eb80334a36b6..12fe6c1f9f2a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2143,8 +2143,6 @@ with pkgs;
     inherit (gst_all_1) gstreamer gst-plugins-base;
   };
 
-  mpd-sima = python3Packages.callPackage ../tools/audio/mpd-sima { };
-
   nltk-data = recurseIntoAttrs (callPackage ../tools/text/nltk-data { });
 
   seabios-coreboot = seabios.override { ___build-type = "coreboot"; };
