From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/38] namespaced-openvpn: migrate to by-name
Date: Mon, 15 Jun 2026 15:53:08 +0000
Message-ID: <532002.patch.6845c6efceae@nixpkgs.nixlore.dev>
In-Reply-To: <532002@nixpkgs.nixlore.dev>
References: <532002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532002/commits/6845c6efceae62c0ed319e626ebd444813f205cc
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9be717162a4793602642aae8a8dd42d344a83d86)
---
 .../by-name/na/namespaced-openvpn/package.nix | 57 +++++++++++++++++++
 .../networking/namespaced-openvpn/default.nix | 57 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 57 insertions(+), 59 deletions(-)
 create mode 100644 pkgs/by-name/na/namespaced-openvpn/package.nix
 delete mode 100644 pkgs/tools/networking/namespaced-openvpn/default.nix

diff --git a/pkgs/by-name/na/namespaced-openvpn/package.nix b/pkgs/by-name/na/namespaced-openvpn/package.nix
new file mode 100644
index 000000000000..2325c09d8d44
--- /dev/null
+++ b/pkgs/by-name/na/namespaced-openvpn/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  openvpn,
+  iproute2,
+  iptables,
+  util-linux,
+}:
+
+python3Packages.buildPythonPackage rec {
+  pname = "namespaced-openvpn";
+  version = "0.6.0";
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "slingamn";
+    repo = pname;
+    rev = "a3fa42b2d8645272cbeb6856e26a7ea9547cb7d1";
+    sha256 = "+Fdaw9EGyFGH9/DSeVJczS8gPzAOv+qn+1U20zQBBqQ=";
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
diff --git a/pkgs/tools/networking/namespaced-openvpn/default.nix b/pkgs/tools/networking/namespaced-openvpn/default.nix
deleted file mode 100644
index 2325c09d8d44..000000000000
--- a/pkgs/tools/networking/namespaced-openvpn/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-  openvpn,
-  iproute2,
-  iptables,
-  util-linux,
-}:
-
-python3Packages.buildPythonPackage rec {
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
index f4e4b06725fa..4e70fbe4edc1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2875,8 +2875,6 @@ with pkgs;
     inherit (llvmPackages) stdenv;
   };
 
-  namespaced-openvpn = callPackage ../tools/networking/namespaced-openvpn { };
-
   update-dotdee = with python3Packages; toPythonApplication update-dotdee;
 
   update-nix-fetchgit = haskell.lib.compose.justStaticExecutables haskellPackages.update-nix-fetchgit;
