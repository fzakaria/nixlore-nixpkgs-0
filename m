From: "Wroclaw" <wroclaw223@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.libagent: 0.15.0 -> 0.16.1
Date: Wed, 11 Mar 2026 21:00:32 +0000
Message-ID: <499027.patch.03b9e20c2311@nixpkgs.nixlore.dev>
In-Reply-To: <499027@nixpkgs.nixlore.dev>
References: <499027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499027/commits/03b9e20c2311cb30c38236315f9468b4be2fd29a
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream also dropped KeepKey and Ledger device support in this release.

diff: https://github.com/romanz/trezor-agent/compare/v0.15.0...libagent/0.16.1
---
 .../python-modules/libagent/default.nix       | 21 ++++++++++++-------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/libagent/default.nix b/pkgs/development/python-modules/libagent/default.nix
index 269057107506..3d3df80e545f 100644
--- a/pkgs/development/python-modules/libagent/default.nix
+++ b/pkgs/development/python-modules/libagent/default.nix
@@ -6,7 +6,7 @@
   buildPythonPackage,
   setuptools,
   cryptography,
-  ed25519,
+  docutils,
   ecdsa,
   gnupg,
   semver,
@@ -18,20 +18,21 @@
   python-daemon,
   pymsgbox,
   pynacl,
+  nix-update-script,
 }:
 
-# When changing this package, please test packages {keepkey,ledger,onlykey,trezor}-agent
+# When changing this package, please test packages {onlykey,trezor}-agent
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "libagent";
-  version = "0.15.0";
+  version = "0.16.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "romanz";
     repo = "trezor-agent";
-    tag = "v${version}";
-    hash = "sha256-NmpFyLjLdR9r1tc06iDNH8Tc7isUelTg13mWPrQvxSc=";
+    tag = "libagent/${finalAttrs.version}";
+    hash = "sha256-JFHBE2o5VSJaz5yeCiXmBchm4/1gA+dZ/PRt3+WENdA=";
   };
 
   # hardcode the path to gpgconf in the libagent library
@@ -53,7 +54,7 @@ buildPythonPackage rec {
     python-daemon
     pymsgbox
     ecdsa
-    ed25519
+    docutils
     mnemonic
     semver
     pynacl
@@ -73,10 +74,14 @@ buildPythonPackage rec {
     "test_get_agent_sock_path"
   ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=libagent/(.*)" ];
+  };
+
   meta = {
     description = "Using hardware wallets as SSH/GPG agent";
     homepage = "https://github.com/romanz/trezor-agent";
     license = lib.licenses.lgpl3Only;
     maintainers = with lib.maintainers; [ np ];
   };
-}
+})
