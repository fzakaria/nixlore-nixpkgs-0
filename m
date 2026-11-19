From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] interception-tools: migrate to by-name, update plugins path
Date: Thu, 19 Nov 2026 00:20:10 +0000
Message-ID: <590172.patch.7edc578b350f@nixpkgs.nixlore.dev>
In-Reply-To: <590172@nixpkgs.nixlore.dev>
References: <590172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590172/commits/7edc578b350f9194c970f4776f14714f03117485
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../in/interception-tools/caps2esc.nix        | 36 +++++++++++++
 .../interception-tools/dual-function-keys.nix | 48 +++++++++++++++++
 .../interception-tools-udevmon-path-fix.patch | 28 ++++++++++
 .../by-name/in/interception-tools/package.nix | 54 +++++++++++++++++++
 .../interception-tools/caps2esc.nix           | 36 -------------
 .../interception-tools/default.nix            | 54 -------------------
 .../interception-tools/dual-function-keys.nix | 48 -----------------
 .../interception-tools-udevmon-path-fix.patch | 28 ----------
 pkgs/top-level/all-packages.nix               |  7 +--
 9 files changed, 168 insertions(+), 171 deletions(-)
 create mode 100644 pkgs/by-name/in/interception-tools/caps2esc.nix
 create mode 100644 pkgs/by-name/in/interception-tools/dual-function-keys.nix
 create mode 100644 pkgs/by-name/in/interception-tools/interception-tools-udevmon-path-fix.patch
 create mode 100644 pkgs/by-name/in/interception-tools/package.nix
 delete mode 100644 pkgs/tools/inputmethods/interception-tools/caps2esc.nix
 delete mode 100644 pkgs/tools/inputmethods/interception-tools/default.nix
 delete mode 100644 pkgs/tools/inputmethods/interception-tools/dual-function-keys.nix
 delete mode 100644 pkgs/tools/inputmethods/interception-tools/interception-tools-udevmon-path-fix.patch

diff --git a/pkgs/by-name/in/interception-tools/caps2esc.nix b/pkgs/by-name/in/interception-tools/caps2esc.nix
new file mode 100644
index 000000000000..b5450e225c0c
--- /dev/null
+++ b/pkgs/by-name/in/interception-tools/caps2esc.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  fetchpatch,
+  cmake,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "caps2esc";
+  version = "0.3.2";
+
+  src = fetchFromGitLab {
+    group = "interception";
+    owner = "linux/plugins";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-gPFElAixiDTTwcl2XKM7MbTkpRrg8ToO5K7H8kz3DHk=";
+  };
+  patches = [
+    (fetchpatch {
+      url = "https://gitlab.com/interception/linux/plugins/caps2esc/-/commit/47ea8022df47b23d5d9603f9fe71b3715e954e4c.patch";
+      sha256 = "sha256-lB+pDwmFWW1fpjOPC6GLpxvrs87crDCNk1s9KnfrDD4=";
+    })
+  ];
+  nativeBuildInputs = [ cmake ];
+
+  meta = {
+    homepage = "https://gitlab.com/interception/linux/plugins/caps2esc";
+    description = "Transforming the most useless key ever into the most useful one";
+    mainProgram = "caps2esc";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/in/interception-tools/dual-function-keys.nix b/pkgs/by-name/in/interception-tools/dual-function-keys.nix
new file mode 100644
index 000000000000..6e362867e267
--- /dev/null
+++ b/pkgs/by-name/in/interception-tools/dual-function-keys.nix
@@ -0,0 +1,48 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  pkg-config,
+  yaml-cpp,
+  libevdev,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "dual-function-keys";
+  version = "1.5.0";
+
+  src = fetchFromGitLab {
+    group = "interception";
+    owner = "linux/plugins";
+    repo = pname;
+    rev = version;
+    hash = "sha256-m/oEczUNKqj0gs/zMOIBxoQaffNg+YyPINMXArkATJ4=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    libevdev
+    yaml-cpp
+  ];
+
+  prePatch = ''
+    substituteInPlace config.mk --replace \
+      '/usr/include/libevdev-1.0' \
+      "$(pkg-config --cflags libevdev | cut -c 3-)"
+  '';
+
+  installFlags = [
+    "DESTDIR=$(out)"
+    "PREFIX="
+  ];
+
+  meta = {
+    homepage = "https://gitlab.com/interception/linux/plugins/dual-function-keys";
+    description = "Tap for one key, hold for another";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ svend ];
+    platforms = lib.platforms.linux;
+    mainProgram = "dual-function-keys";
+  };
+}
diff --git a/pkgs/by-name/in/interception-tools/interception-tools-udevmon-path-fix.patch b/pkgs/by-name/in/interception-tools/interception-tools-udevmon-path-fix.patch
new file mode 100644
index 000000000000..2f2062c3f49a
--- /dev/null
+++ b/pkgs/by-name/in/interception-tools/interception-tools-udevmon-path-fix.patch
@@ -0,0 +1,28 @@
+diff --git a/udevmon.cpp b/udevmon.cpp
+index 70a28be..60fcbe2 100644
+--- a/udevmon.cpp
++++ b/udevmon.cpp
+@@ -101,7 +101,11 @@ struct cmd {
+                     for (size_t j = 0; j < cmds[i].size(); ++j)
+                         command[j] = const_cast<char *>(cmds[i][j].c_str());
+                     command[cmds[i].size()] = nullptr;
+-                    char *environment[]     = {nullptr};
++                    std::string path_env = "PATH=";
++                    path_env += std::getenv("PATH");
++                    char *environment[]     = {
++                        const_cast<char *>(path_env.c_str()),
++                        nullptr};
+                     setpgid(0, 0);
+                     execvpe(command[0], command.get(), environment);
+                     std::string e = "exec failed for \"";
+@@ -348,7 +352,10 @@ struct job {
+                         command[j] = const_cast<char *>(cmds[i][j].c_str());
+                     command[cmds[i].size()] = nullptr;
+                     std::string variables   = "DEVNODE=" + devnode;
++                    std::string path_env = "PATH=";
++                    path_env += std::getenv("PATH");
+                     char *environment[]     = {
++                        const_cast<char *>(path_env.c_str()),
+                         const_cast<char *>(variables.c_str()), nullptr};
+                     setpgid(0, 0);
+                     execvpe(command[0], command.get(), environment);
diff --git a/pkgs/by-name/in/interception-tools/package.nix b/pkgs/by-name/in/interception-tools/package.nix
new file mode 100644
index 000000000000..f66433408840
--- /dev/null
+++ b/pkgs/by-name/in/interception-tools/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  fetchpatch,
+  pkg-config,
+  cmake,
+  yaml-cpp,
+  libevdev,
+  udev,
+  boost,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "interception-tools";
+  version = "0.6.8";
+  src = fetchFromGitLab {
+    owner = "interception/linux";
+    repo = "tools";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-jhdgfCWbkF+jD/iXsJ+fYKOtPymxcC46Q4w0aqpvcek=";
+  };
+
+  patches = [
+    # Fix PATH forwarding to child processes.
+    # See #126681 issue for more information
+    ./interception-tools-udevmon-path-fix.patch
+    (fetchpatch {
+      name = "Bump-CMake-minimum-version-to-3.10";
+      url = "https://gitlab.com/interception/linux/tools/-/commit/110c9b39b54eae9acd16fa6d64539ce9886b5684.patch";
+      hash = "sha256-vLm7LvXh/pGA12gUpt9vt2XTWFqkdjQFOyRzaDRghHI=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+  buildInputs = [
+    libevdev
+    udev
+    yaml-cpp
+    boost
+  ];
+
+  meta = {
+    description = "Minimal composable infrastructure on top of libudev and libevdev";
+    homepage = "https://gitlab.com/interception/linux/tools";
+    changelog = "https://gitlab.com/interception/linux/tools/-/tags/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/tools/inputmethods/interception-tools/caps2esc.nix b/pkgs/tools/inputmethods/interception-tools/caps2esc.nix
deleted file mode 100644
index b5450e225c0c..000000000000
--- a/pkgs/tools/inputmethods/interception-tools/caps2esc.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  fetchpatch,
-  cmake,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "caps2esc";
-  version = "0.3.2";
-
-  src = fetchFromGitLab {
-    group = "interception";
-    owner = "linux/plugins";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-gPFElAixiDTTwcl2XKM7MbTkpRrg8ToO5K7H8kz3DHk=";
-  };
-  patches = [
-    (fetchpatch {
-      url = "https://gitlab.com/interception/linux/plugins/caps2esc/-/commit/47ea8022df47b23d5d9603f9fe71b3715e954e4c.patch";
-      sha256 = "sha256-lB+pDwmFWW1fpjOPC6GLpxvrs87crDCNk1s9KnfrDD4=";
-    })
-  ];
-  nativeBuildInputs = [ cmake ];
-
-  meta = {
-    homepage = "https://gitlab.com/interception/linux/plugins/caps2esc";
-    description = "Transforming the most useless key ever into the most useful one";
-    mainProgram = "caps2esc";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/tools/inputmethods/interception-tools/default.nix b/pkgs/tools/inputmethods/interception-tools/default.nix
deleted file mode 100644
index f66433408840..000000000000
--- a/pkgs/tools/inputmethods/interception-tools/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  fetchpatch,
-  pkg-config,
-  cmake,
-  yaml-cpp,
-  libevdev,
-  udev,
-  boost,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "interception-tools";
-  version = "0.6.8";
-  src = fetchFromGitLab {
-    owner = "interception/linux";
-    repo = "tools";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-jhdgfCWbkF+jD/iXsJ+fYKOtPymxcC46Q4w0aqpvcek=";
-  };
-
-  patches = [
-    # Fix PATH forwarding to child processes.
-    # See #126681 issue for more information
-    ./interception-tools-udevmon-path-fix.patch
-    (fetchpatch {
-      name = "Bump-CMake-minimum-version-to-3.10";
-      url = "https://gitlab.com/interception/linux/tools/-/commit/110c9b39b54eae9acd16fa6d64539ce9886b5684.patch";
-      hash = "sha256-vLm7LvXh/pGA12gUpt9vt2XTWFqkdjQFOyRzaDRghHI=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-  buildInputs = [
-    libevdev
-    udev
-    yaml-cpp
-    boost
-  ];
-
-  meta = {
-    description = "Minimal composable infrastructure on top of libudev and libevdev";
-    homepage = "https://gitlab.com/interception/linux/tools";
-    changelog = "https://gitlab.com/interception/linux/tools/-/tags/v${finalAttrs.version}";
-    license = lib.licenses.gpl3Only;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/tools/inputmethods/interception-tools/dual-function-keys.nix b/pkgs/tools/inputmethods/interception-tools/dual-function-keys.nix
deleted file mode 100644
index 6e362867e267..000000000000
--- a/pkgs/tools/inputmethods/interception-tools/dual-function-keys.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  pkg-config,
-  yaml-cpp,
-  libevdev,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "dual-function-keys";
-  version = "1.5.0";
-
-  src = fetchFromGitLab {
-    group = "interception";
-    owner = "linux/plugins";
-    repo = pname;
-    rev = version;
-    hash = "sha256-m/oEczUNKqj0gs/zMOIBxoQaffNg+YyPINMXArkATJ4=";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [
-    libevdev
-    yaml-cpp
-  ];
-
-  prePatch = ''
-    substituteInPlace config.mk --replace \
-      '/usr/include/libevdev-1.0' \
-      "$(pkg-config --cflags libevdev | cut -c 3-)"
-  '';
-
-  installFlags = [
-    "DESTDIR=$(out)"
-    "PREFIX="
-  ];
-
-  meta = {
-    homepage = "https://gitlab.com/interception/linux/plugins/dual-function-keys";
-    description = "Tap for one key, hold for another";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ svend ];
-    platforms = lib.platforms.linux;
-    mainProgram = "dual-function-keys";
-  };
-}
diff --git a/pkgs/tools/inputmethods/interception-tools/interception-tools-udevmon-path-fix.patch b/pkgs/tools/inputmethods/interception-tools/interception-tools-udevmon-path-fix.patch
deleted file mode 100644
index 2f2062c3f49a..000000000000
--- a/pkgs/tools/inputmethods/interception-tools/interception-tools-udevmon-path-fix.patch
+++ /dev/null
@@ -1,28 +0,0 @@
-diff --git a/udevmon.cpp b/udevmon.cpp
-index 70a28be..60fcbe2 100644
---- a/udevmon.cpp
-+++ b/udevmon.cpp
-@@ -101,7 +101,11 @@ struct cmd {
-                     for (size_t j = 0; j < cmds[i].size(); ++j)
-                         command[j] = const_cast<char *>(cmds[i][j].c_str());
-                     command[cmds[i].size()] = nullptr;
--                    char *environment[]     = {nullptr};
-+                    std::string path_env = "PATH=";
-+                    path_env += std::getenv("PATH");
-+                    char *environment[]     = {
-+                        const_cast<char *>(path_env.c_str()),
-+                        nullptr};
-                     setpgid(0, 0);
-                     execvpe(command[0], command.get(), environment);
-                     std::string e = "exec failed for \"";
-@@ -348,7 +352,10 @@ struct job {
-                         command[j] = const_cast<char *>(cmds[i][j].c_str());
-                     command[cmds[i].size()] = nullptr;
-                     std::string variables   = "DEVNODE=" + devnode;
-+                    std::string path_env = "PATH=";
-+                    path_env += std::getenv("PATH");
-                     char *environment[]     = {
-+                        const_cast<char *>(path_env.c_str()),
-                         const_cast<char *>(variables.c_str()), nullptr};
-                     setpgid(0, 0);
-                     execvpe(command[0], command.get(), environment);
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3caa339be39c..3a5f1aba9e53 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1731,12 +1731,9 @@ with pkgs;
     };
   };
 
-  interception-tools = callPackage ../tools/inputmethods/interception-tools { };
   interception-tools-plugins = recurseIntoAttrs {
-    caps2esc = callPackage ../tools/inputmethods/interception-tools/caps2esc.nix { };
-    dual-function-keys =
-      callPackage ../tools/inputmethods/interception-tools/dual-function-keys.nix
-        { };
+    caps2esc = callPackage ../by-name/in/interception-tools/caps2esc.nix { };
+    dual-function-keys = callPackage ../by-name/in/interception-tools/dual-function-keys.nix { };
   };
 
   blacken-docs = with python3Packages; toPythonApplication blacken-docs;
