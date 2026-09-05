From: "Eamon Caton" <eamon@cy2sec.comm.eng.osaka-u.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sip: fix python3Packages.pyqt5 build by backporting upstream fix
Date: Sat, 05 Sep 2026 08:17:15 +0000
Message-ID: <560134.patch.38cdd7721239@nixpkgs.nixlore.dev>
In-Reply-To: <560134@nixpkgs.nixlore.dev>
References: <560134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560134/commits/38cdd772123957251dfc785dc3654eb6579d58fd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 60e5dfaea812532a924bdf4c98eb1385fb0b2e50)
---
 pkgs/development/python-modules/sip/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/sip/default.nix b/pkgs/development/python-modules/sip/default.nix
index dd64f16ead8b..d5d3497e1003 100644
--- a/pkgs/development/python-modules/sip/default.nix
+++ b/pkgs/development/python-modules/sip/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  fetchpatch,
   fetchPypi,
   setuptools,
   setuptools-scm,
@@ -32,6 +33,16 @@ buildPythonPackage rec {
     setuptools
   ];
 
+  patches = [
+    # Backports pyqt5 compile failure fix from upstream
+    # https://github.com/Python-SIP/sip/issues/114
+    (fetchpatch {
+      name = "legacy-api-binding-fix.patch";
+      url = "https://github.com/Python-SIP/sip/commit/09598895c607f3e41f0249ade217ace0a4da6437.patch";
+      hash = "sha256-v0YeHyg0ymB0v32gpVRbMBIUk9U2etjs93VuOGPGg2M=";
+    })
+  ];
+
   # There aren't tests
   doCheck = false;
 
