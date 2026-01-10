From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] persistent-evdev: refactor derivation
Date: Sat, 10 Jan 2026 21:01:28 +0000
Message-ID: <478818.patch.5ced646b4799@nixpkgs.nixlore.dev>
In-Reply-To: <478818@nixpkgs.nixlore.dev>
References: <478818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478818/commits/5ced646b4799b385dc43e758ef16b9733ea6d720
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

namespaced-openvpn: migrate to by-name, refactor derivation

pdd: migrate to by-name, refactor derivation

tautulli: refactor derivation
---
 .../by-name/na/namespaced-openvpn/package.nix | 58 +++++++++++++++++++
 pkgs/by-name/pd/pdd/package.nix               | 50 ++++++++++++++++
 pkgs/by-name/pe/persistent-evdev/package.nix  |  6 +-
 pkgs/by-name/ta/tautulli/package.nix          |  7 ++-
 pkgs/tools/misc/pdd/default.nix               | 49 ----------------
 .../networking/namespaced-openvpn/default.nix | 57 ------------------
 pkgs/top-level/all-packages.nix               |  4 --
 7 files changed, 116 insertions(+), 115 deletions(-)
 create mode 100644 pkgs/by-name/na/namespaced-openvpn/package.nix
 create mode 100644 pkgs/by-name/pd/pdd/package.nix
 delete mode 100644 pkgs/tools/misc/pdd/default.nix
 delete mode 100644 pkgs/tools/networking/namespaced-openvpn/default.nix

diff --git a/pkgs/by-name/na/namespaced-openvpn/package.nix b/pkgs/by-name/na/namespaced-openvpn/package.nix
new file mode 100644
index 000000000000..03f66798d634
--- /dev/null
+++ b/pkgs/by-name/na/namespaced-openvpn/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  openvpn,
+  iproute2,
+  iptables,
+  util-linux,
+}:
+
+python3Packages.buildPythonPackage {
+  pname = "namespaced-openvpn";
+  version = "0.6.0";
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "slingamn";
+    repo = "namespaced-openvpn";
+    rev = "a3fa42b2d8645272cbeb6856e26a7ea9547cb7d1";
+    hash = "sha256-+Fdaw9EGyFGH9/DSeVJczS8gPzAOv+qn+1U20zQBBqQ=
+";
+  };
+
+  buildInputs = [
+    openvpn
+    iproute2
+    util-linux
+  ];
+
+  postPatch = ''
+    substituteInPlace namespaced-openvpn \
+      --replace-fail "/usr/sbin/openvpn" "${openvpn}/bin/openvpn" \
+      --replace-fail "/sbin/ip" "${iproute2}/bin/ip" \
+      --replace-fail "/usr/bin/nsenter" "${util-linux}/bin/nsenter" \
+      --replace-fail "/bin/mount" "${util-linux}/bin/mount" \
+      --replace-fail "/bin/umount" "${util-linux}/bin/umount"
+
+    substituteInPlace seal-unseal-gateway \
+      --replace-fail "/sbin/iptables" "${iptables}/bin/iptables"
+  '';
+
+  dontBuild = true;
+  doCheck = false;
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp namespaced-openvpn seal-unseal-gateway $out/bin
+  '';
+
+  meta = {
+    homepage = "https://github.com/slingamn/namespaced-openvpn";
+    description = "Network namespace isolation for OpenVPN tunnels";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.lodi ];
+    platforms = lib.platforms.linux;
+    mainProgram = "namespaced-openvpn";
+  };
+}
diff --git a/pkgs/by-name/pd/pdd/package.nix b/pkgs/by-name/pd/pdd/package.nix
new file mode 100644
index 000000000000..6b0725769b16
--- /dev/null
+++ b/pkgs/by-name/pd/pdd/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "pdd";
+  version = "1.7";
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "jarun";
+    repo = "pdd";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jQCjqQxvJU2oYLSWpFriJIfD0EbqBx59AvRX77pX0Cg=";
+  };
+
+  postPatch = ''
+    patchShebangs auto-completion/zsh/zsh_completion.py
+  '';
+
+  preInstall = ''
+    mkdir -p $out/share/bash-completion/compilations
+    mkdir -p $out/share/zsh/site-functions
+    mkdir -p $out/share/fish/vendor_completions.d
+  '';
+
+  dependencies = [
+    python3Packages.python-dateutil
+  ];
+
+  installFlags = [ "PREFIX=$(out)" ];
+
+  meta = {
+    homepage = "https://github.com/jarun/pdd";
+    description = "Tiny date, time diff calculator";
+    longDescription = ''
+      There are times you want to check how old you are (in years, months, days)
+      or how long you need to wait for the next flash sale or the number of days
+      left of your notice period in your current job. pdd (Python3 Date Diff) is
+      a small cmdline utility to calculate date and time difference. If no
+      program arguments are specified it shows the current date, time and
+      timezone.
+    '';
+    maintainers = [ ];
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "pdd";
+  };
+})
diff --git a/pkgs/by-name/pe/persistent-evdev/package.nix b/pkgs/by-name/pe/persistent-evdev/package.nix
index 309a2f749980..5f2e34564e1d 100644
--- a/pkgs/by-name/pe/persistent-evdev/package.nix
+++ b/pkgs/by-name/pe/persistent-evdev/package.nix
@@ -17,9 +17,9 @@ python3Packages.buildPythonPackage {
     hash = "sha256-d0i6DL/qgDELet4ew2lyVqzd9TApivRxL3zA3dcsQXY=";
   };
 
-  propagatedBuildInputs = with python3Packages; [
-    evdev
-    pyudev
+  dependencies = [
+    python3Packages.evdev
+    python3Packages.pyudev
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ta/tautulli/package.nix b/pkgs/by-name/ta/tautulli/package.nix
index c50c8750ccbd..fb40ea0fda3a 100644
--- a/pkgs/by-name/ta/tautulli/package.nix
+++ b/pkgs/by-name/ta/tautulli/package.nix
@@ -10,7 +10,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
   version = "2.17.0";
   pyproject = false;
 
-  pythonPath = [ python3Packages.setuptools ];
+  pythonPath = [
+    python3Packages.setuptools
+  ];
+
   nativeBuildInputs = [
     python3Packages.wrapPython
     makeWrapper
@@ -56,6 +59,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     homepage = "https://tautulli.com/";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ rhoriguchi ];
+    maintainers = [ lib.maintainers.rhoriguchi ];
   };
 })
diff --git a/pkgs/tools/misc/pdd/default.nix b/pkgs/tools/misc/pdd/default.nix
deleted file mode 100644
index 433d28c19b0b..000000000000
--- a/pkgs/tools/misc/pdd/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchFromGitHub,
-  python-dateutil,
-}:
-
-buildPythonApplication rec {
-  pname = "pdd";
-  version = "1.7";
-  pyproject = false;
-
-  src = fetchFromGitHub {
-    owner = "jarun";
-    repo = "pdd";
-    tag = "v${version}";
-    hash = "sha256-jQCjqQxvJU2oYLSWpFriJIfD0EbqBx59AvRX77pX0Cg=";
-  };
-
-  postPatch = ''
-    patchShebangs auto-completion/zsh/zsh_completion.py
-  '';
-
-  preInstall = ''
-    mkdir -p $out/share/bash-completion/compilations
-    mkdir -p $out/share/zsh/site-functions
-    mkdir -p $out/share/fish/vendor_completions.d
-  '';
-
-  dependencies = [ python-dateutil ];
-
-  installFlags = [ "PREFIX=$(out)" ];
-
-  meta = {
-    homepage = "https://github.com/jarun/pdd";
-    description = "Tiny date, time diff calculator";
-    longDescription = ''
-      There are times you want to check how old you are (in years, months, days)
-      or how long you need to wait for the next flash sale or the number of days
-      left of your notice period in your current job. pdd (Python3 Date Diff) is
-      a small cmdline utility to calculate date and time difference. If no
-      program arguments are specified it shows the current date, time and
-      timezone.
-    '';
-    maintainers = [ ];
-    license = lib.licenses.gpl3Plus;
-    mainProgram = "pdd";
-  };
-}
diff --git a/pkgs/tools/networking/namespaced-openvpn/default.nix b/pkgs/tools/networking/namespaced-openvpn/default.nix
deleted file mode 100644
index a19e2aa53903..000000000000
--- a/pkgs/tools/networking/namespaced-openvpn/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildPythonPackage,
-  openvpn,
-  iproute2,
-  iptables,
-  util-linux,
-}:
-
-buildPythonPackage rec {
-  pname = "namespaced-openvpn";
-  version = "0.6.0";
-  pyproject = false;
-
-  src = fetchFromGitHub {
-    owner = "slingamn";
-    repo = pname;
-    rev = "a3fa42b2d8645272cbeb6856e26a7ea9547cb7d1";
-    sha256 = "+Fdaw9EGyFGH9/DSeVJczS8gPzAOv+qn+1U20zQBBqQ=";
-  };
-
-  buildInputs = [
-    openvpn
-    iproute2
-    util-linux
-  ];
-
-  postPatch = ''
-    substituteInPlace namespaced-openvpn \
-      --replace-fail "/usr/sbin/openvpn" "${openvpn}/bin/openvpn" \
-      --replace-fail "/sbin/ip" "${iproute2}/bin/ip" \
-      --replace-fail "/usr/bin/nsenter" "${util-linux}/bin/nsenter" \
-      --replace-fail "/bin/mount" "${util-linux}/bin/mount" \
-      --replace-fail "/bin/umount" "${util-linux}/bin/umount"
-
-    substituteInPlace seal-unseal-gateway \
-      --replace-fail "/sbin/iptables" "${iptables}/bin/iptables"
-  '';
-
-  dontBuild = true;
-  doCheck = false;
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp namespaced-openvpn seal-unseal-gateway $out/bin
-  '';
-
-  meta = {
-    homepage = "https://github.com/slingamn/namespaced-openvpn";
-    description = "Network namespace isolation for OpenVPN tunnels";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.lodi ];
-    platforms = lib.platforms.linux;
-    mainProgram = "namespaced-openvpn";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 150bcab5ad99..95c3f5ba1743 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3098,8 +3098,6 @@ with pkgs;
     inherit (llvmPackages) stdenv;
   };
 
-  namespaced-openvpn = python3Packages.callPackage ../tools/networking/namespaced-openvpn { };
-
   update-dotdee = with python3Packages; toPythonApplication update-dotdee;
 
   update-nix-fetchgit = haskell.lib.compose.justStaticExecutables haskellPackages.update-nix-fetchgit;
@@ -3159,8 +3157,6 @@ with pkgs;
     polkitSupport = true;
   };
 
-  pdd = python3Packages.callPackage ../tools/misc/pdd { };
-
   pdfminer = with python3Packages; toPythonApplication pdfminer-six;
 
   pdfium-binaries-v8 = pdfium-binaries.override { withV8 = true; };
