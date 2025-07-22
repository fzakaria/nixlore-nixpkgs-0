From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fwbuilder: migrate to by-name
Date: Tue, 22 Jul 2025 15:56:02 +0000
Message-ID: <427489.patch.5329425f2e0c@nixpkgs.nixlore.dev>
In-Reply-To: <427489@nixpkgs.nixlore.dev>
References: <427489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427489/commits/5329425f2e0c77bf2220aff541acebf0dc37b202
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fw/fwbuilder/package.nix     | 56 +++++++++++++++++++++++
 pkgs/tools/security/fwbuilder/default.nix | 56 -----------------------
 pkgs/top-level/all-packages.nix           |  2 -
 3 files changed, 56 insertions(+), 58 deletions(-)
 create mode 100644 pkgs/by-name/fw/fwbuilder/package.nix
 delete mode 100644 pkgs/tools/security/fwbuilder/default.nix

diff --git a/pkgs/by-name/fw/fwbuilder/package.nix b/pkgs/by-name/fw/fwbuilder/package.nix
new file mode 100644
index 000000000000..284e302f0188
--- /dev/null
+++ b/pkgs/by-name/fw/fwbuilder/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  wrapQtAppsHook,
+  wayland,
+  wayland-protocols,
+  qtwayland,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "fwbuilder";
+  version = "6.0.0-rc1";
+
+  src = fetchFromGitHub {
+    owner = "fwbuilder";
+    repo = "fwbuilder";
+    rev = "v${version}";
+    hash = "sha256-j5HjGcIqq93Ca9OBqEgSotoSXyw+q6Fqxa3hKk1ctwQ=";
+  };
+
+  postPatch = ''
+    # Avoid blanket -Werror as it triggers on any minor compiler
+    # warnings like deprecated functions or invalid indentat8ion.
+    # Leave fixing these problems to upstream.
+    substituteInPlace CMakeLists.txt --replace ';-Werror;' ';'
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    wayland
+    wayland-protocols
+    qtwayland
+  ];
+
+  meta = with lib; {
+    description = "GUI Firewall Management Application";
+    longDescription = ''
+      Firewall Builder is a GUI firewall management application for iptables,
+      PF, Cisco ASA/PIX/FWSM, Cisco router ACL and more. Firewall configuration
+      data is stored in a central file that can scale to hundreds of firewalls
+      managed from a single UI.
+    '';
+    homepage = "https://github.com/fwbuilder/fwbuilder";
+    license = licenses.gpl2Only;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.elatov ];
+  };
+}
diff --git a/pkgs/tools/security/fwbuilder/default.nix b/pkgs/tools/security/fwbuilder/default.nix
deleted file mode 100644
index 284e302f0188..000000000000
--- a/pkgs/tools/security/fwbuilder/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  ninja,
-  wrapQtAppsHook,
-  wayland,
-  wayland-protocols,
-  qtwayland,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "fwbuilder";
-  version = "6.0.0-rc1";
-
-  src = fetchFromGitHub {
-    owner = "fwbuilder";
-    repo = "fwbuilder";
-    rev = "v${version}";
-    hash = "sha256-j5HjGcIqq93Ca9OBqEgSotoSXyw+q6Fqxa3hKk1ctwQ=";
-  };
-
-  postPatch = ''
-    # Avoid blanket -Werror as it triggers on any minor compiler
-    # warnings like deprecated functions or invalid indentat8ion.
-    # Leave fixing these problems to upstream.
-    substituteInPlace CMakeLists.txt --replace ';-Werror;' ';'
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    wayland
-    wayland-protocols
-    qtwayland
-  ];
-
-  meta = with lib; {
-    description = "GUI Firewall Management Application";
-    longDescription = ''
-      Firewall Builder is a GUI firewall management application for iptables,
-      PF, Cisco ASA/PIX/FWSM, Cisco router ACL and more. Firewall configuration
-      data is stored in a central file that can scale to hundreds of firewalls
-      managed from a single UI.
-    '';
-    homepage = "https://github.com/fwbuilder/fwbuilder";
-    license = licenses.gpl2Only;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.elatov ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bdbc642c239a..9f84e0681d4c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1088,8 +1088,6 @@ with pkgs;
 
   gp-saml-gui = python3Packages.callPackage ../tools/networking/gp-saml-gui { };
 
-  fwbuilder = libsForQt5.callPackage ../tools/security/fwbuilder { };
-
   inherit (callPackages ../tools/networking/ivpn/default.nix { })
     ivpn
     ivpn-service
