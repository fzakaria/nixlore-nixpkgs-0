From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pysatochip: init a 0.18.7
Date: Fri, 04 Sep 2026 01:51:07 +0000
Message-ID: <559720.patch.701b5c0d1079@nixpkgs.nixlore.dev>
In-Reply-To: <559720@nixpkgs.nixlore.dev>
References: <559720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559720/commits/701b5c0d1079c97ffe9c654c5c03d21dfbb3393d
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysatochip/default.nix     | 47 ++++++++++++++++---
 1 file changed, 41 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pysatochip/default.nix b/pkgs/development/python-modules/pysatochip/default.nix
index 8673fd0e3a2e..091128a82c77 100644
--- a/pkgs/development/python-modules/pysatochip/default.nix
+++ b/pkgs/development/python-modules/pysatochip/default.nix
@@ -2,33 +2,68 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  cbor2,
   certifi,
+  click,
   cryptography,
+  mnemonic,
   pyaes,
+  pycryptodomex,
   pyopenssl,
   pyscard,
+  pytestCheckHook,
+  setuptools,
+  websockets,
 }:
 
 buildPythonPackage rec {
   pname = "pysatochip";
-  version = "0.18.0";
-  format = "setuptools";
+  version = "0.18.7";
+  pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "toporin";
+    owner = "Toporin";
     repo = "pysatochip";
     tag = "v${version}";
-    hash = "sha256-Axtxd/Jmdqo6JayCbDNk5wOToXT7/GlEKxWMC12mXyc=";
+    hash = "sha256-J4VGdeC+IowqWnCP8JFWGU8yPEaYCzfVn6F025/mwKY=";
   };
 
-  propagatedBuildInputs = [
+  postPatch = ''
+    # Make the optional 'nostr' dependency lazy in the CLI module.
+    # We do not package 'nostr' (python-nostr) because it is unmaintained upstream,
+    # relies on outdated 'secp256k1' bindings incompatible with modern libsecp256k1,
+    # and is only needed for the single 'nostr_publish_message' command.
+    substituteInPlace satochip_cli.py \
+      --replace-fail "from nostr.event import Event, EventKind" "try:
+        from nostr.event import Event, EventKind
+    except ImportError:
+        Event = EventKind = None"
+  '';
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    cbor2
+    certifi
+    click
     cryptography
+    mnemonic
     pyaes
+    pycryptodomex
     pyopenssl
     pyscard
+    websockets
   ];
 
-  nativeCheckInputs = [ certifi ];
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  enabledTestPaths = [
+    "tests"
+  ];
 
   pythonImportsCheck = [ "pysatochip" ];
 
