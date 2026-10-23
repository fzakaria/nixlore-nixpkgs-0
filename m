From: "Holiu618" <Holiu618@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.websockify: fix build
Date: Fri, 23 Oct 2026 03:12:56 +0000
Message-ID: <577639.patch.09e1465f3dca@nixpkgs.nixlore.dev>
In-Reply-To: <577639@nixpkgs.nixlore.dev>
References: <577639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577639/commits/09e1465f3dcae7650d389fe13c8d0273b7ea9423
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/websockify/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/websockify/default.nix b/pkgs/development/python-modules/websockify/default.nix
index b7f348fd9cf3..b515b59bf899 100644
--- a/pkgs/development/python-modules/websockify/default.nix
+++ b/pkgs/development/python-modules/websockify/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   setuptools,
   jwcrypto,
   numpy,
@@ -26,6 +27,15 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-b57L4o071zEt/gX9ZVzEpcnp0RCeo3peZrby2mccJgQ=";
   };
 
+  patches = [
+    # https://github.com/novnc/websockify/pull/638
+    (fetchpatch {
+      name = "replace-test-symmetric-key.patch";
+      url = "https://github.com/novnc/websockify/commit/f1e281d2c446380a0a8af7575a92b23ad65c6d4d.patch";
+      hash = "sha256-l+j+baTDSEXhOajUKxaT21ET1iEnpiBHwysYnTt3ghk=";
+    })
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
