From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Pakcages.pcapy-ng: modernize
Date: Thu, 20 Aug 2026 12:14:42 +0000
Message-ID: <554679.patch.5487f7fdc5c0@nixpkgs.nixlore.dev>
In-Reply-To: <554679@nixpkgs.nixlore.dev>
References: <554679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554679/commits/5487f7fdc5c07498f44ea259b974a3bda359e398
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pcapy-ng/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pcapy-ng/default.nix b/pkgs/development/python-modules/pcapy-ng/default.nix
index 1cd0fdd6ee07..0873fbaa33be 100644
--- a/pkgs/development/python-modules/pcapy-ng/default.nix
+++ b/pkgs/development/python-modules/pcapy-ng/default.nix
@@ -6,20 +6,23 @@
   libpcap,
   pkgconfig,
   pytestCheckHook,
+  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pcapy-ng";
   version = "2.1.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "stamparm";
     repo = "pcapy-ng";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-7Bm+cEK2cAvsRO1v9m3iwdt0kx0bz0YKSpCd4p3JsYk=";
   };
 
+  build-system = [ setuptools ];
+
   nativeBuildInputs = [
     cython
     pkgconfig
@@ -42,7 +45,8 @@ buildPythonPackage rec {
   meta = {
     description = "Module to interface with the libpcap packet capture library";
     homepage = "https://github.com/stamparm/pcapy-ng/";
+    changelog = "https://github.com/stamparm/pcapy-ng/releases/tag/finalAttrs.src.tag";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
