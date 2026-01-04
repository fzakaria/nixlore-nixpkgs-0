From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.willow: disable flaky test
Date: Sun, 04 Jan 2026 15:33:56 +0000
Message-ID: <476880.patch.a2755f65ee72@nixpkgs.nixlore.dev>
In-Reply-To: <476880@nixpkgs.nixlore.dev>
References: <476880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476880/commits/a2755f65ee720880cc1d57c50d8bee36ea085a45
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/willow/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/willow/default.nix b/pkgs/development/python-modules/willow/default.nix
index 36e258874a33..987eaad438dc 100644
--- a/pkgs/development/python-modules/willow/default.nix
+++ b/pkgs/development/python-modules/willow/default.nix
@@ -43,6 +43,11 @@ buildPythonPackage rec {
   ]
   ++ lib.concatAttrValues optional-dependencies;
 
+  disabledTests = [
+    # Flaky: wand.exceptions.MissingDelegateError: no decode delegate for this image format
+    "test_gif"
+  ];
+
   meta = {
     description = "Python image library that sits on top of Pillow, Wand and OpenCV";
     homepage = "https://github.com/torchbox/Willow/";
