From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {worldengine-cli,python3Packages.worldengine}: drop
Date: Sat, 04 Oct 2025 04:23:04 +0000
Message-ID: <448436.patch.ec255bbab1ad@nixpkgs.nixlore.dev>
In-Reply-To: <448436@nixpkgs.nixlore.dev>
References: <448436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448436/commits/ec255bbab1ad631c3c25348d05bd4dc0d41163ec
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has been marked broken for at least a full release cycle.

Dropping per RFC 180.
---
 .../python-modules/worldengine/default.nix    | 77 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 -
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 5 files changed, 2 insertions(+), 81 deletions(-)
 delete mode 100644 pkgs/development/python-modules/worldengine/default.nix

diff --git a/pkgs/development/python-modules/worldengine/default.nix b/pkgs/development/python-modules/worldengine/default.nix
deleted file mode 100644
index f1d47ef83cb8..000000000000
--- a/pkgs/development/python-modules/worldengine/default.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  gdal,
-  h5py,
-  noise,
-  numpy,
-  protobuf,
-  purepng,
-  pyplatec,
-  six,
-  isPy27,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "worldengine";
-  version = "0.19.0";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "Mindwerks";
-    repo = "worldengine";
-    rev = "v${version}";
-    sha256 = "1xrckb0dn2841gvp32n18gib14bpi77hmjw3r9jiyhg402iip7ry";
-  };
-
-  src-data = fetchFromGitHub {
-    owner = "Mindwerks";
-    repo = "worldengine-data";
-    rev = "029051e707f4702cb2af1a23b8222cca7dc88930";
-    sha256 = "06xbf8gj3ljgr11v1n8jbs2q8pdf9wz53xdgkhpm8hdnjahgdxdm";
-  };
-
-  postUnpack = ''
-    ln -s ${src-data} worldengine-data
-  '';
-
-  propagatedBuildInputs = [
-    gdal
-    h5py
-    noise
-    numpy
-    protobuf
-    purepng
-    pyplatec
-    six
-  ];
-
-  prePatch = ''
-    substituteInPlace setup.py \
-      --replace pypng>=0.0.18 purepng \
-      --replace 'numpy>=1.9.2, <= 1.10.0.post2' 'numpy' \
-      --replace 'argparse==1.2.1' "" \
-      --replace 'protobuf==3.0.0a3' 'protobuf' \
-      --replace 'noise==1.2.2' 'noise' \
-      --replace 'PyPlatec==1.4.0' 'PyPlatec' \
-
-    substituteInPlace \
-      worldengine/{draw.py,hdf5_serialization.py} \
-      --replace numpy.float float
-  '';
-
-  doCheck = !isPy27; # google namespace clash
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  disabledTests = [ "TestSerialization" ];
-
-  meta = with lib; {
-    broken = true;
-    homepage = "https://github.com/mindwerks/worldengine";
-    description = "World generator using simulation of plates, rain shadow, erosion, etc";
-    license = licenses.mit;
-    maintainers = with maintainers; [ rardiol ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1ad33906f1d2..2b08c2f30edf 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2693,6 +2693,7 @@ mapAliases {
   wordpress6_5 = wordpress_6_5; # Added 2024-08-03
   wordpress_6_5 = throw "'wordpress_6_5' has been removed in favor of the latest version"; # Added 2024-11-11
   wordpress_6_6 = throw "'wordpress_6_6' has been removed in favor of the latest version"; # Added 2024-11-17
+  worldengine-cli = throw "'worldengine-cli' has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-04
   wormhole-rs = magic-wormhole-rs; # Added 2022-05-30. preserve, reason: Arch package name, main binary name
   wpa_supplicant_ro_ssids = lib.warnOnInstantiate "Deprecated package: Please use wpa_supplicant instead. Read-only SSID patches are now upstream!" wpa_supplicant;
   wrapLisp_old = throw "Lisp packages have been redesigned. See 'lisp-modules' in the nixpkgs manual."; # Added 2024-05-07
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8f7965364e78..006f3e3ea494 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13219,8 +13219,6 @@ with pkgs;
 
   wofi-pass = callPackage ../../pkgs/tools/security/pass/wofi-pass.nix { };
 
-  worldengine-cli = python3Packages.worldengine;
-
   wrapFirefox = callPackage ../applications/networking/browsers/firefox/wrapper.nix { };
 
   wrapThunderbird = callPackage ../applications/networking/mailreaders/thunderbird/wrapper.nix { };
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index f17434b17512..e55c4925eb01 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -870,6 +870,7 @@ mapAliases ({
   webhelpers = throw "webhelpers has been removed because it is unmaintained and upstream is gone"; # added 2024-07-27
   websocket_client = websocket-client; # added 2021-06-15
   word2vec = throw "word2vec has been removed because it is abandoned"; # added 2023-05-22
+  worldengine = throw "worldengine has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-04
   wsnsimpy = throw "wsnsimpy has been removed, it was unmaintained and no more compatible with Python 3.12"; # added 2025-04-01
   wxPython_4_0 = throw "wxPython_4_0 has been removed, use wxpython instead"; # added 2023-03-19
   wxPython_4_1 = throw "wxPython_4_1 has been removed, use wxpython instead"; # added 2023-03-19
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1dd003ebee66..74c02dfb9a90 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20156,8 +20156,6 @@ self: super: with self; {
 
   world-bank-data = callPackage ../development/python-modules/world-bank-data { };
 
-  worldengine = callPackage ../development/python-modules/worldengine { };
-
   wrapcco = callPackage ../development/python-modules/wrapcco { };
 
   wrapio = callPackage ../development/python-modules/wrapio { };
