From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.pylibjpeg-libjpeg: unvendor libjpeg source
Date: Sun, 17 Aug 2025 21:04:21 +0000
Message-ID: <434557.patch.bfe89bb8c8c5@nixpkgs.nixlore.dev>
In-Reply-To: <434557@nixpkgs.nixlore.dev>
References: <434557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434557/commits/bfe89bb8c8c594b7e8f8738a4692954633d277e7
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pylibjpeg-libjpeg/default.nix           | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylibjpeg-libjpeg/default.nix b/pkgs/development/python-modules/pylibjpeg-libjpeg/default.nix
index 4f54cca42a7b..1462b8a1fd2b 100644
--- a/pkgs/development/python-modules/pylibjpeg-libjpeg/default.nix
+++ b/pkgs/development/python-modules/pylibjpeg-libjpeg/default.nix
@@ -11,6 +11,7 @@
   pydicom,
   pylibjpeg-data,
   pylibjpeg,
+  libjpeg-tools,
 }:
 
 let
@@ -25,13 +26,15 @@ let
       owner = "pydicom";
       repo = "pylibjpeg-libjpeg";
       tag = "v${self.version}";
-      hash = "sha256-xqSA1cutTsH9k4l9CW96n/CURzkAyDi3PZylZeedVjA=";
-      fetchSubmodules = true;
+      hash = "sha256-P01pofPLTOa5ynsCkLnxiMzVfCg4tbT+/CcpPTeSViw=";
     };
 
     postPatch = ''
       substituteInPlace pyproject.toml \
         --replace-fail 'poetry-core >=1.8,<2' 'poetry-core'
+      rmdir lib/libjpeg
+      cp -r ${libjpeg-tools.src} lib/libjpeg
+      chmod u+w lib/libjpeg
     '';
 
     build-system = [
