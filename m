From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.textstat: fix build
Date: Sun, 26 Jul 2026 11:28:38 +0000
Message-ID: <545920.patch.da44678a773a@nixpkgs.nixlore.dev>
In-Reply-To: <545920@nixpkgs.nixlore.dev>
References: <545920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545920/commits/da44678a773a7b589794188762e120ffd23cb7ea
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #545866
---
 pkgs/development/python-modules/textstat/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/textstat/default.nix b/pkgs/development/python-modules/textstat/default.nix
index eea22e506584..873e2c9c2125 100644
--- a/pkgs/development/python-modules/textstat/default.nix
+++ b/pkgs/development/python-modules/textstat/default.nix
@@ -20,6 +20,14 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-VMWwhwyGMFaKNLHoDG3gw1/jzSYCDBH3Yq4pE4JZTTo=";
   };
 
+  # Version 0.7.13 still has 0.7.12 set as it's version. That makes pythonMetadataCheckPhase unhappy.
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "0.7.12" "0.7.13"
+    substituteInPlace textstat/__init__.py \
+      --replace-fail "0, 7, 12" "0, 7, 13"
+  '';
+
   build-system = [
     setuptools
   ];
