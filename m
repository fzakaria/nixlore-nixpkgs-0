From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/17] kapow: migrate to pkgs/by-name
Date: Wed, 29 Oct 2025 03:12:04 +0000
Message-ID: <456661.patch.bced968114ca@nixpkgs.nixlore.dev>
In-Reply-To: <456661@nixpkgs.nixlore.dev>
References: <456661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456661/commits/bced968114ca1ab7aa5dff697bb662ea44153ea0
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/kapow/default.nix | 38 ------------------------
 pkgs/by-name/ka/kapow/package.nix        | 35 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 --
 3 files changed, 35 insertions(+), 40 deletions(-)
 delete mode 100644 pkgs/applications/misc/kapow/default.nix
 create mode 100644 pkgs/by-name/ka/kapow/package.nix

diff --git a/pkgs/applications/misc/kapow/default.nix b/pkgs/applications/misc/kapow/default.nix
deleted file mode 100644
index 3943eb96f721..000000000000
--- a/pkgs/applications/misc/kapow/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  stdenv,
-  qmake,
-  fetchFromGitHub,
-  qtbase,
-  qttools,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "kapow";
-  version = "1.5.10";
-
-  src = fetchFromGitHub {
-    owner = "gottcode";
-    repo = "kapow";
-    rev = "v${version}";
-    sha256 = "1fz9fb4w21ax8hjs6dwfn2410ig4lqvzdlijq0jcj3jbgxd4i1gw";
-  };
-
-  nativeBuildInputs = [
-    qmake
-    qttools
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [ qtbase ];
-
-  meta = with lib; {
-    description = "Punch clock to track time spent on projects";
-    mainProgram = "kapow";
-    homepage = "https://gottcode.org/kapow/";
-    maintainers = with maintainers; [ orivej ];
-    platforms = platforms.linux;
-    license = licenses.gpl3Plus;
-  };
-}
diff --git a/pkgs/by-name/ka/kapow/package.nix b/pkgs/by-name/ka/kapow/package.nix
new file mode 100644
index 000000000000..789c9ef19cd9
--- /dev/null
+++ b/pkgs/by-name/ka/kapow/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "kapow";
+  version = "1.5.10";
+
+  src = fetchFromGitHub {
+    owner = "gottcode";
+    repo = "kapow";
+    rev = "v${version}";
+    sha256 = "1fz9fb4w21ax8hjs6dwfn2410ig4lqvzdlijq0jcj3jbgxd4i1gw";
+  };
+
+  nativeBuildInputs = [
+    libsForQt5.qmake
+    libsForQt5.qttools
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [ libsForQt5.qtbase ];
+
+  meta = with lib; {
+    description = "Punch clock to track time spent on projects";
+    mainProgram = "kapow";
+    homepage = "https://gottcode.org/kapow/";
+    maintainers = with maintainers; [ orivej ];
+    platforms = platforms.linux;
+    license = licenses.gpl3Plus;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5f4ea5b8818b..29121569c230 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11552,8 +11552,6 @@ with pkgs;
     ;
   k3s = k3s_1_34;
 
-  kapow = libsForQt5.callPackage ../applications/misc/kapow { };
-
   okteta = libsForQt5.callPackage ../applications/editors/okteta { };
 
   k4dirstat = libsForQt5.callPackage ../applications/misc/k4dirstat { };
