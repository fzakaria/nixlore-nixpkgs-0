From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.ofxclient: drop
Date: Tue, 26 Aug 2025 00:05:06 +0000
Message-ID: <436948.patch.791ed45f2167@nixpkgs.nixlore.dev>
In-Reply-To: <436948@nixpkgs.nixlore.dev>
References: <436948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436948/commits/791ed45f2167c23a86a99e18aef075663fad1c88
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ofxclient/default.nix      | 43 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 45 deletions(-)
 delete mode 100644 pkgs/development/python-modules/ofxclient/default.nix

diff --git a/pkgs/development/python-modules/ofxclient/default.nix b/pkgs/development/python-modules/ofxclient/default.nix
deleted file mode 100644
index 5d1952dd967f..000000000000
--- a/pkgs/development/python-modules/ofxclient/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  ofxhome,
-  ofxparse,
-  beautifulsoup4,
-  lxml,
-  keyring,
-}:
-
-buildPythonPackage rec {
-  version = "2.0.3";
-  format = "setuptools";
-  pname = "ofxclient";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0jdhqsbl34yn3n0x6mwsnl58c25v5lp6vr910c2hk7l74l5y7538";
-  };
-
-  patchPhase = ''
-    substituteInPlace setup.py --replace '"argparse",' ""
-  '';
-
-  # ImportError: No module named tests
-  doCheck = false;
-
-  propagatedBuildInputs = [
-    ofxhome
-    ofxparse
-    beautifulsoup4
-    lxml
-    keyring
-  ];
-
-  meta = {
-    homepage = "https://github.com/captin411/ofxclient";
-    description = "OFX client for downloading transactions from banks";
-    mainProgram = "ofxclient";
-    license = lib.licenses.mit;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index a495cb3fccda..b37f4df39f0e 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -457,6 +457,7 @@ mapAliases {
   oauth = throw "oauth has been removed as it is unmaintained"; # added 2025-05-16
   objax = throw "objax has been removed because the upstream project was archived."; # Added 2025-10-04
   ocrmypdf_16 = throw "'ocrmypdf_16' was removed because paperless-ngx no longer uses it"; # Added 2026-07-23
+  ofxclient = throw "ofxclient has been removed as upstream has been unmaintained for 6 years"; # Added 2025-08-26
   openai-triton = throw "'openai-triton' has been renamed to/replaced by 'triton'"; # Converted to throw 2025-10-29
   openai-triton-bin = throw "'openai-triton-bin' has been renamed to/replaced by 'triton-bin'"; # Converted to throw 2025-10-29
   openai-triton-cuda = throw "'openai-triton-cuda' has been renamed to/replaced by 'triton-cuda'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6d3a3fb79ae8..3924712845bc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12385,8 +12385,6 @@ self: super: with self; {
 
   offtrac = callPackage ../development/python-modules/offtrac { };
 
-  ofxclient = callPackage ../development/python-modules/ofxclient { };
-
   ofxhome = callPackage ../development/python-modules/ofxhome { };
 
   ofxparse = callPackage ../development/python-modules/ofxparse { };
