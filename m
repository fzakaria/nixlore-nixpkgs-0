From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.zebrafy: handle pypdfium2 5.x
Date: Sun, 24 Aug 2025 01:45:25 +0000
Message-ID: <436330.patch.0a89c97fd8a6@nixpkgs.nixlore.dev>
In-Reply-To: <436330@nixpkgs.nixlore.dev>
References: <436330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436330/commits/0a89c97fd8a6fa913734236523b0fea5af05a2ba
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zebrafy/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/zebrafy/default.nix b/pkgs/development/python-modules/zebrafy/default.nix
index c3bf90c078f0..b68ac63bdd6f 100644
--- a/pkgs/development/python-modules/zebrafy/default.nix
+++ b/pkgs/development/python-modules/zebrafy/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   setuptools,
   setuptools-scm,
   pillow,
@@ -22,6 +23,14 @@ buildPythonPackage rec {
     hash = "sha256-B8jrFQh5swDMfYjdMcY0Hh2VAzknDwarDKVAML6F2r4=";
   };
 
+  patches = [
+    # fix compatibility with pypdfium2 5.x: https://github.com/miikanissi/zebrafy/pull/20
+    (fetchpatch {
+      url = "https://github.com/miikanissi/zebrafy/pull/20/commits/cc15c4a28d9e8aec022d22397ff752600b9ede52.patch";
+      hash = "sha256-KAjfKPqmTvfoQN7YPLayPyq2sueDASyU/lMCgLCl1RU=";
+    })
+  ];
+
   build-system = [
     setuptools
     setuptools-scm
