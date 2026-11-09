From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.robotframework: fix isatty with detached buffers on python 3.14
Date: Mon, 09 Nov 2026 12:57:51 +0000
Message-ID: <585436.patch.5e85f4de6ad2@nixpkgs.nixlore.dev>
In-Reply-To: <585436@nixpkgs.nixlore.dev>
References: <585436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585436/commits/5e85f4de6ad2cbdeec15d2c110889a36d0a2709c
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/robotframework/default.nix            | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/robotframework/default.nix b/pkgs/development/python-modules/robotframework/default.nix
index b3abccc3e125..fdf51c365573 100644
--- a/pkgs/development/python-modules/robotframework/default.nix
+++ b/pkgs/development/python-modules/robotframework/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   setuptools,
   jsonschema,
   python,
@@ -19,6 +20,14 @@ buildPythonPackage rec {
     hash = "sha256-SSjVrbe3uBqCMEUYjrk2lxHpxzdU6QK2xvEFszhT6lc=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "fix-isatty-with-detached-buffers.patch";
+      url = "https://github.com/robotframework/robotframework/commit/ca249542582f2b5d69a409e32bc7e11967ff7237.patch";
+      hash = "sha256-/Vc5SUPhJkamrJyfgl/9SZb1OiGTsbZMQHDDpizR0L4=";
+    })
+  ];
+
   build-system = [ setuptools ];
 
   nativeCheckInputs = [ jsonschema ];
