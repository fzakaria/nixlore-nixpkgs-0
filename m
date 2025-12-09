From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python313Packages.publicsuffix2: devendor publicsuffix-list
Date: Tue, 09 Dec 2025 10:18:41 +0000
Message-ID: <469252.patch.2c6add1698cd@nixpkgs.nixlore.dev>
In-Reply-To: <469252@nixpkgs.nixlore.dev>
References: <469252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469252/commits/2c6add1698cdbbea0dd7966490ea7a17504b6359
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/publicsuffix2/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/publicsuffix2/default.nix b/pkgs/development/python-modules/publicsuffix2/default.nix
index c11880a620c3..cb845c249d50 100644
--- a/pkgs/development/python-modules/publicsuffix2/default.nix
+++ b/pkgs/development/python-modules/publicsuffix2/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
+  publicsuffix-list,
 }:
 let
   tagVersion = "2.2019-12-21";
@@ -27,6 +28,9 @@ buildPythonPackage {
     # only used to update the interal publicsuffix list
     substituteInPlace setup.py \
       --replace "'requests >= 2.7.0'," ""
+
+    rm src/publicsuffix2/public_suffix_list.dat
+    ln -s ${publicsuffix-list}/share/publicsuffix/public_suffix_list.dat src/publicsuffix2/public_suffix_list.dat
   '';
 
   pythonImportsCheck = [ "publicsuffix2" ];
