From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bayespy: fix test_message_to_parent with numpy 2.4
Date: Tue, 12 May 2026 06:22:29 +0000
Message-ID: <519271.patch.0f452806cf6a@nixpkgs.nixlore.dev>
In-Reply-To: <519271@nixpkgs.nixlore.dev>
References: <519271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519271/commits/0f452806cf6aed03adeea41d65eb965abf3c1410
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bayespy/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/bayespy/default.nix b/pkgs/development/python-modules/bayespy/default.nix
index 9046ff2bf25a..824fd0694a97 100644
--- a/pkgs/development/python-modules/bayespy/default.nix
+++ b/pkgs/development/python-modules/bayespy/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
   setuptools,
   numpy,
   scipy,
@@ -22,6 +23,13 @@ buildPythonPackage rec {
     hash = "sha256-kx87XY4GCL1PQIeZyovEbrPyCC/EVA6Hdvt+3P/D6VI=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      url = "https://salsa.debian.org/python-team/packages/python-bayespy/-/raw/071f54815608b31aebac8f8e83bc532b2c632a48/debian/patches/numpy2.4-compat.patch";
+      hash = "sha256-Tk3z94+vbGaSIqGFFRQZz0pcXI1Fzcbnva3oWnv502U=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace versioneer.py \
       --replace-fail SafeConfigParser ConfigParser \
