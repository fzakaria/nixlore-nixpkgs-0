From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-xapp: 2.4.2 -> 3.0.0
Date: Sun, 16 Nov 2025 13:31:17 +0000
Message-ID: <462232.patch.f469a436744a@nixpkgs.nixlore.dev>
In-Reply-To: <462232@nixpkgs.nixlore.dev>
References: <462232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462232/commits/f469a436744a4e0ee562593923f96a2668d7ff07
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/python3-xapp/compare/2.4.2...3.0.0
---
 pkgs/development/python-modules/python-xapp/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-xapp/default.nix b/pkgs/development/python-modules/python-xapp/default.nix
index 698f9735fd21..54d8e7a256e1 100644
--- a/pkgs/development/python-modules/python-xapp/default.nix
+++ b/pkgs/development/python-modules/python-xapp/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "python-xapp";
-  version = "2.4.2";
+  version = "3.0.0";
 
   format = "other";
 
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "linuxmint";
     repo = "python-xapp";
     rev = version;
-    hash = "sha256-Gbm4YT9ZyrROOAbKz5xYd9J9YG9cUL2Oo6dDCPciaBs=";
+    hash = "sha256-OvYbMu/2cQLTHHbHh4zESf1X22AfZe8ZEfzeOBDcU90=";
   };
 
   nativeBuildInputs = [
@@ -43,6 +43,10 @@ buildPythonPackage rec {
   postPatch = ''
     substituteInPlace "xapp/os.py" \
       --replace-fail "/usr/bin/pkexec" "${polkit}/bin/pkexec"
+
+    # We actually want the localedir provided by the caller.
+    substituteInPlace "xapp/util/__init__.py" \
+      --replace-fail "/usr/share/locale" "/run/current-system/sw/share/locale"
   '';
 
   doCheck = false;
