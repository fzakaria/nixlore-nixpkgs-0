From: "teohz" <gitstuff@teohz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3a: 2.1.1 -> 2.4.0
Date: Tue, 28 Oct 2025 17:28:13 +0000
Message-ID: <456502.patch.bc4c68594c1a@nixpkgs.nixlore.dev>
In-Reply-To: <456502@nixpkgs.nixlore.dev>
References: <456502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456502/commits/bc4c68594c1a552ae00299ba8408bb15eed35361
X-GitHub-Login: teohz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i3/i3a/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/i3/i3a/package.nix b/pkgs/by-name/i3/i3a/package.nix
index 525b990f0e8f..77383d86e3d9 100644
--- a/pkgs/by-name/i3/i3a/package.nix
+++ b/pkgs/by-name/i3/i3a/package.nix
@@ -6,17 +6,18 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "i3a";
-  version = "2.1.1";
+  version = "2.4.0";
   format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-b1bB7Gto4aL1rbQXIelBVhutjIvZY+K+Y66BGN7OcCs=";
+    hash = "sha256-BcGAFFq3UEj4o7nNQ9aStueKmeDNIqSIqkYWhs2Tnqg=";
   };
 
   build-system = [
     python3Packages.setuptools
     python3Packages.setuptools-scm
+    python3Packages.hatchling
   ];
 
   dependencies = [ python3Packages.i3ipc ];
@@ -25,11 +26,15 @@ python3Packages.buildPythonApplication rec {
 
   pythonImportsCheck = [ "i3a" ];
 
-  meta = with lib; {
+  meta = {
     changelog = "https://git.goral.net.pl/i3a.git/log/";
     description = "Set of scripts used for automation of i3 and sway window manager layouts";
     homepage = "https://git.goral.net.pl/i3a.git/about";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ moni ];
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      moni
+      teohz
+    ];
+    broken = python3Packages.python.version < "3.11";
   };
 }
