From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.pynest2d: fix build
Date: Tue, 04 Nov 2025 16:00:03 +0000
Message-ID: <458513.patch.3c6f8e70701a@nixpkgs.nixlore.dev>
In-Reply-To: <458513@nixpkgs.nixlore.dev>
References: <458513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458513/commits/3c6f8e70701a2305cdc95170cd4590c4616bb634
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pynest2d/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pynest2d/default.nix b/pkgs/development/python-modules/pynest2d/default.nix
index 87cbebb03d7f..5fb72a4cbdb0 100644
--- a/pkgs/development/python-modules/pynest2d/default.nix
+++ b/pkgs/development/python-modules/pynest2d/default.nix
@@ -7,6 +7,7 @@
   libnest2d,
   sip4,
   clipper,
+  distutils,
 }:
 
 buildPythonPackage rec {
@@ -25,8 +26,14 @@ buildPythonPackage rec {
     libnest2d
     sip4
     clipper
+    distutils
   ];
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+    sip4
+  ];
+
+  strictDeps = true;
 
   CLIPPER_PATH = "${clipper.out}";
 
